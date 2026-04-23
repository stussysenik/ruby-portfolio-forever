import { render } from 'solid-js/web';
import { createSignal, For } from 'solid-js';

const parser = new DOMParser();

function AdminApp(props) {
  const [posts, setPosts] = createSignal(props.posts);
  const [deleting, setDeleting] = createSignal(null);

  const destroy = async (id) => {
    if (!confirm('Delete?')) return;
    setDeleting(id);
    await fetch(`/admin/posts/${id}`, { method: 'DELETE', headers: { 'X-CSRF-Token': document.querySelector('meta[name="csrf-token"]').content } });
    setPosts(posts().filter(p => p.id !== id));
  };

  return (
    <div class="overflow-x-auto">
      <table class="w-full text-left text-sm">
        <thead class="border-b border-white/10">
          <tr>
            <th class="pb-3 font-medium opacity-60">Title</th>
            <th class="pb-3 font-medium opacity-60">Status</th>
            <th class="pb-3 font-medium opacity-60 text-right">Actions</th>
          </tr>
        </thead>
        <tbody class="divide-y divide-white/5">
          <For each={posts()}>
            {(post) => (
              <tr class="group">
                <td class="py-3">
                  <a href={`/admin/posts/${post.id}/edit`} class="hover:text-[var(--accent-green)] transition-colors">
                    {post.title}
                  </a>
                </td>
                <td class="py-3">
                  <span class={`text-xs px-2 py-0.5 rounded-full ${post.published ? 'bg-[var(--accent-green)]/20 text-[var(--accent-green)]' : 'bg-white/10'}`}>
                    {post.published ? 'Live' : 'Draft'}
                  </span>
                </td>
                <td class="py-3 text-right">
                  <button
                    onClick={() => destroy(post.id)}
                    disabled={deleting() === post.id}
                    class="text-xs opacity-40 hover:opacity-100 hover:text-red-400 transition-opacity disabled:opacity-20"
                  >
                    Delete
                  </button>
                </td>
              </tr>
            )}
          </For>
        </tbody>
      </table>
    </div>
  );
}

const root = document.getElementById('admin-root');
if (root) {
  const data = JSON.parse(document.getElementById('admin-app').dataset.posts);
  render(() => <AdminApp posts={data} />, root);
}

// Minimal view transition wrapper for internal links
document.addEventListener('click', async (e) => {
  const a = e.target.closest('a');
  if (!a || !a.href || a.href.startsWith('#') || a.target || e.ctrlKey || e.metaKey) return;
  if (a.origin !== location.origin) return;
  e.preventDefault();
  if (!document.startViewTransition) {
    location.href = a.href;
    return;
  }
  const t = document.startViewTransition(async () => {
    const res = await fetch(a.href);
    if (!res.ok) {
      location.href = a.href;
      return;
    }
    const html = await res.text();
    const doc = parser.parseFromString(html, 'text/html');
    document.title = doc.title;
    document.querySelector('meta[name="csrf-token"]')?.setAttribute('content', doc.querySelector('meta[name="csrf-token"]')?.content || '');
    document.body.innerHTML = doc.body.innerHTML;
    window.history.pushState({}, '', a.href);
    const newRoot = document.getElementById('admin-root');
    if (newRoot) {
      const newData = JSON.parse(document.getElementById('admin-app').dataset.posts);
      render(() => <AdminApp posts={newData} />, newRoot);
    }
  });
  await t.finished;
});
