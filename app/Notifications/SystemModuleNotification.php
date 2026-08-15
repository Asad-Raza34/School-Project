<?php

namespace App\Notifications;

use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Notifications\Notification;

class SystemModuleNotification extends Notification implements ShouldQueue
{
    use Queueable;

    public function __construct(
        public string $title,
        public string $description,
        public string $relatedModule,
        public string $notificationType,
        public array $meta = [],
    ) {
    }

    public function via(object $notifiable): array
    {
        return ['database'];
    }

    public function toArray(object $notifiable): array
    {
        return array_merge($this->meta, [
            'title' => $this->title,
            'description' => $this->description,
            'related_module' => $this->relatedModule,
            'notification_type' => $this->notificationType,
        ]);
    }
}
