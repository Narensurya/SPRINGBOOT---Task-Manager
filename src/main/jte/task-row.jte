@import com.Naren.tasks.Task
@param Task task

<tr id="task-${task.getId()}">
    <td class="whitespace-nowrap py-4 pl-4 pr-3 text-sm font-medium text-white">
        ${task.getDescription()}
    </td>
    <td class="whitespace-nowrap px-3 py-4 text-sm text-gray-300">
        <span class="inline-flex rounded-full bg-yellow-800/30 px-2 text-xs text-yellow-300">Pending</span>
    </td>
    <td class="text-right pr-4">
        <button hx-delete="/tasks/${task.getId()}"
                hx-target="closest tr"
                hx-swap="outerHTML"
                hx-confirm="Delete this task?"
                class="text-red-400 hover:text-red-300 text-sm font-medium">
            Delete
        </button>
    </td>
</tr>