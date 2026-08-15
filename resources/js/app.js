import './bootstrap';

import Alpine from 'alpinejs';

window.Alpine = Alpine;

window.schoolShell = function (notificationMeta, currentPath) {
    return {
        sidebarOpen: false,
        showNotifications: false,
        darkMode: false,
        meta: notificationMeta || {},
        path: currentPath || '/',
        pollTimer: null,
        hrefs: {
            messages: '/chat',
            homework: '/student/homework',
            results: '/student/results',
            attendance: '/student/attendance',
            planner: '/student/monthly-planners',
            system: '/notifications',
        },

        init() {
            this.darkMode = localStorage.getItem('sms-dark-mode') === 'true'
                || (!localStorage.getItem('sms-dark-mode') && window.matchMedia('(prefers-color-scheme: dark)').matches);

            ['messages', 'homework', 'results', 'attendance', 'planner', 'system'].forEach((section) => {
                if (this.isSectionActive(section)) {
                    this.markSeen(section);
                }
            });

            this.pollTimer = window.setInterval(() => this.refreshUnreadNotifications(), 30000);
        },

        async refreshUnreadNotifications() {
            try {
                const response = await window.axios.get('/notifications/unread');
                const count = Number(response?.data?.count || 0);
                this.meta.system = {
                    count,
                    latest: count > 0 ? Math.floor(Date.now() / 1000) : Number(this.meta?.system?.latest || 0),
                };
            } catch (error) {
                // Keep the existing bell state if polling is unavailable.
            }
        },

        toggleDark() {
            this.darkMode = !this.darkMode;
            localStorage.setItem('sms-dark-mode', this.darkMode ? 'true' : 'false');
        },

        storageKey(section) {
            return `sms-seen-${section}`;
        },

        markSeen(section) {
            const latest = Number(this.meta?.[section]?.latest || 0);
            if (latest > 0) {
                localStorage.setItem(this.storageKey(section), String(latest));
            }
        },

        isSectionActive(section) {
            const checks = {
                messages: ['/chat'],
                homework: ['/student/homework', '/parent/homework', '/teacher/homework', '/add-homework'],
                results: ['/student/results', '/parent/results', '/teacher/marks', '/test-marks', '/add-test-mark'],
                attendance: ['/student/attendance', '/parent/attendance', '/teacher/attendance', '/attendance'],
                planner: ['/student/monthly-planners', '/parent/monthly-planners', '/teacher/monthly-planners'],
                system: ['/notifications'],
            };

            return (checks[section] || []).some((prefix) => this.path.startsWith(prefix));
        },

        sectionCount(section) {
            const item = this.meta?.[section];
            if (!item) return 0;
            const count = Number(item.count || 0);
            const latest = Number(item.latest || 0);
            if (count < 1 || latest < 1) return 0;
            if (section === 'messages') return count;
            const seen = Number(localStorage.getItem(this.storageKey(section)) || 0);
            return latest > seen ? count : 0;
        },

        totalUnread() {
            return ['messages', 'homework', 'results', 'attendance', 'planner', 'system']
                .reduce((total, section) => total + this.sectionCount(section), 0);
        },

        notificationList() {
            const roleAwareHref = (section) => {
                const first = document.querySelector(`[data-section="${section}"]`);
                return first?.getAttribute('href') || this.hrefs[section] || '/dashboard';
            };

            return [
                { key: 'messages', label: 'Messages', href: roleAwareHref('messages'), count: this.sectionCount('messages') },
                { key: 'homework', label: 'Homework', href: roleAwareHref('homework'), count: this.sectionCount('homework') },
                { key: 'results', label: 'Results', href: roleAwareHref('results'), count: this.sectionCount('results') },
                { key: 'attendance', label: 'Attendance alerts', href: roleAwareHref('attendance'), count: this.sectionCount('attendance') },
                { key: 'planner', label: 'Planner tasks', href: roleAwareHref('planner'), count: this.sectionCount('planner') },
                { key: 'system', label: 'Notification center', href: '/notifications', count: this.sectionCount('system') },
            ];
        },
    };
};

Alpine.start();
