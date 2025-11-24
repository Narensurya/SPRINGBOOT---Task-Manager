@import com.Naren.tasks.Task
@param java.util.List<Task> tasks

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Task Manager</title>
    <!-- HTMX for real-time updates -->
    
</head>
<body class="bg-gray-900 text-white min-h-screen">
<div class="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8 py-10">
    <!-- Header -->
    <div class="sm:flex sm:items-center mb-8">
        <div class="sm:flex-auto">
            <h1 class="text-2xl font-bold text-white">Task Manager</h1>
            <p class="mt-1 text-sm text-gray-400">
                A list of all your tasks including their description and status.
            </p>
        </div>
        <!-- Add Task Form -->
        <div class="mt-4 sm:ml-16 sm:mt-0 sm:flex-none">
            <form hx-post="/add-task"
                  hx-target="#taskTableBody"
                  hx-swap="beforeend"
                  hx-on::after-request="this.reset()"
                  class="flex gap-2">
                <input type="text"
                       name="title"
                       placeholder="Enter a new task"
                       required
                       class="flex-1 rounded-l-md border-0 bg-white/10 px-4 py-2 text-white placeholder:text-gray-400 
                              ring-1 ring-inset ring-white/10 focus:ring-2 focus:ring-inset focus:ring-indigo-500 
                              sm:text-sm sm:leading-6">
                <button type="submit"
                        class="rounded-r-md bg-indigo-600 px-5 py-2 text-sm font-semibold text-white 
                               hover:bg-indigo-500 focus-visible:outline focus-visible:outline-2 
                               focus-visible:outline-offset-2 focus-visible:outline-indigo-600">
                    Add Task
                </button>
            </form>
        </div>
    </div>

    <!-- Task Table -->
    <div class="mt-8 flow-root">
        <div class="-mx-4 -my-2 overflow-x-auto sm:-mx-6 lg:-mx-8">
            <div class="inline-block min-w-full py-2 align-middle sm:px-6 lg:px-8">
                <table class="min-w-full divide-y divide-gray-700">
                    <thead>
                    <tr>
                        <th scope="col"
                            class="py-3.5 pl-4 pr-3 text-left text-sm font-semibold text-white sm:pl-0">
                            Task
                        </th>
                        <th scope="col"
                            class="px-3 py-3.5 text-left text-sm font-semibold text-white">
                            Status
                        </th>
                        <th scope="col"
                            class="relative py-3.5 pl-3 pr-4 text-right text-sm font-semibold text-white sm:pr-0">
                            Actions
                        </th>
                    </tr>
                    </thead>
                    <tbody id="taskTableBody" class="divide-y divide-gray-800">
                    @for(Task task : tasks)
                        @template.task-row(task = task)
                    @endfor
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<script src="https://unpkg.com/htmx.org@1.9.10"></script>
<script src="https://cdn.tailwindcss.com"></script>

<script>
  htmx.on("htmx:configRequest", function(e) {
    e.detail.headers["X-CSRF-TOKEN"] = "@csrf()";
  });
</script>
</body>
</html>