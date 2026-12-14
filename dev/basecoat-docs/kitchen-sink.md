# Kitchen Sink

## Accordion

```html
<section class="accordion">
  <details open>
    <summary>
      What are your shipping options?
      <svg class="lucide lucide-chevron-down" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6" /></svg>
    </summary>
    <section>We offer standard (5-7 days), express (2-3 days), and overnight shipping. Free shipping on international orders.</section>
  </details>
  <details>
    <summary>
      What is your return policy?
      <svg class="lucide lucide-chevron-down" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6" /></svg>
    </summary>
    <section>You can return items within 30 days of delivery. Items must be unused and in their original packaging.</section>
  </details>
  <details>
    <summary>
      How can I contact customer support?
      <svg class="lucide lucide-chevron-down" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6" /></svg>
    </summary>
    <section>Email support@example.com or use live chat during business hours.</section>
  </details>
</section>
```

## Alert

```html
<div class="grid items-start gap-4">
  <div class="alert"><svg class="lucide lucide-circle-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10" /><path d="m9 12 2 2 4-4" /></svg>
    <h2>Payment successful</h2>
    <p>Your payment of $29.99 has been processed. A receipt has been sent to your email address.</p>
  </div>
  <div class="alert"><svg class="lucide lucide-info" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10" /><path d="M12 16v-4" /><path d="M12 8h.01" /></svg>
    <h2>New feature available</h2>
    <p>We've added dark mode support. You can enable it in your account settings.</p>
  </div>
</div>
```

## Alert Dialog

```html
<button type="button" onclick="document.getElementById('demo-alert-dialog').showModal()" class="btn" data-variant="outline">Show Dialog</button>
<dialog id="demo-alert-dialog" class="alert-dialog" role="alertdialog" aria-labelledby="demo-alert-dialog-title" aria-describedby="demo-alert-dialog-description">
  <div>
    <header>
      <h2 id="demo-alert-dialog-title">Are you absolutely sure?</h2>
      <p id="demo-alert-dialog-description">This action cannot be undone. This will permanently delete your account and remove your data from our servers.</p>
    </header>
    <footer>
      <button class="btn" data-variant="outline" onclick="this.closest('dialog').close()">Cancel</button>
      <button class="btn" onclick="this.closest('dialog').close()">Continue</button>
    </footer>
  </div>
</dialog>
```

## Aspect Ratio

```html
<div class="aspect-video w-full max-w-sm overflow-hidden rounded-lg bg-muted">
  <img src="https://avatar.vercel.sh/shadcn1" alt="Abstract geometric artwork" class="h-full w-full object-cover grayscale dark:brightness-20" />
</div>
```

## Attachment

```html
<div class="mx-auto flex w-full max-w-sm flex-col gap-3 py-12">
  <ul class="attachment-group" tabindex="0" role="list" aria-label="Attached images">
    <li class="attachment" data-orientation="vertical">
      <figure>
        <img src="https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=900&amp;auto=format&amp;fit=crop&amp;q=80" alt="Workspace" loading="lazy" />
      </figure>
      <section>
        <p dir="auto">workspace.png</p>
        <p>PNG · 820 KB</p>
      </section>
    </li>
    <li class="attachment" data-orientation="vertical">
      <figure>
        <img src="https://images.unsplash.com/photo-1497215728101-856f4ea42174?w=900&amp;auto=format&amp;fit=crop&amp;q=80" alt="Desk" loading="lazy" />
      </figure>
      <section>
        <p dir="auto">desk-reference.jpg</p>
        <p>JPG · 1.1 MB</p>
      </section>
    </li>
    <li class="attachment" data-orientation="vertical">
      <figure>
        <img src="https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=900&amp;auto=format&amp;fit=crop&amp;q=80" alt="Office" loading="lazy" />
      </figure>
      <section>
        <p dir="auto">office-reference.jpg</p>
        <p>JPG · 940 KB</p>
      </section>
    </li>
  </ul>
  <div class="attachment w-full" data-state="uploading">
    <figure aria-hidden="true">
      <svg aria-hidden="true" class="animate-spin motion-reduce:animate-none" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" ><path d="M21 12a9 9 0 1 1-6.219-8.56" /></svg>
    </figure>
    <section>
      <p dir="auto">sales-dashboard.pdf</p>
      <p>Uploading · 64%</p>
    </section>
    <div>
      <button type="button" class="btn" data-variant="ghost" data-size="icon-xs" aria-label="Cancel sales-dashboard.pdf upload" onclick="const attachment = this.closest('.attachment'); const parent = attachment.parentElement; if (!parent.hasAttribute('tabindex')) parent.tabIndex = -1; parent.focus({ preventScroll: true }); attachment.remove()">
        <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" ><path d="M18 6 6 18" /><path d="m6 6 12 12" /></svg>
      </button>
    </div>
  </div>
  <div class="attachment w-full">
    <figure aria-hidden="true">
      <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" ><path d="M10 12.5 8 15l2 2.5" /><path d="m14 12.5 2 2.5-2 2.5" /><path d="M14 2v4a2 2 0 0 0 2 2h4" /><path d="M15 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V7z" /></svg>
    </figure>
    <section>
      <p dir="auto">message-renderer.tsx</p>
      <p>TypeScript · 12 KB</p>
    </section>
    <div>
      <button type="button" class="btn" data-variant="ghost" data-size="icon-xs" aria-label="Remove message-renderer.tsx" onclick="const attachment = this.closest('.attachment'); const parent = attachment.parentElement; if (!parent.hasAttribute('tabindex')) parent.tabIndex = -1; parent.focus({ preventScroll: true }); attachment.remove()">
        <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" ><path d="M18 6 6 18" /><path d="m6 6 12 12" /></svg>
      </button>
    </div>
  </div>
</div>
```

## Avatar

```html
<div class="flex flex-row flex-wrap items-center gap-12">
  <span class="avatar">
    <img src="https://github.com/shadcn.png" alt="@shadcn" />
    <span aria-hidden="true">CN</span>
  </span>
  <span class="avatar rounded-lg">
    <img src="https://github.com/evilrabbit.png" alt="@evilrabbit" />
    <span aria-hidden="true">ER</span>
  </span>
  <div class="avatar-group [&_.avatar]:grayscale">
    <span class="avatar">
      <img src="https://github.com/shadcn.png" alt="@shadcn" />
      <span aria-hidden="true">CN</span>
    </span>
    <span class="avatar">
      <img src="https://github.com/maxleiter.png" alt="@maxleiter" />
      <span aria-hidden="true">LR</span>
    </span>
    <span class="avatar">
      <img src="https://github.com/evilrabbit.png" alt="@evilrabbit" />
      <span aria-hidden="true">ER</span>
    </span>
  </div>
</div>
```

## Badge

```html
<div class="flex flex-wrap gap-2">
  <span class="badge">Badge</span>
  <span class="badge" data-variant="secondary">Secondary</span>
  <span class="badge" data-variant="destructive">Destructive</span>
  <span class="badge" data-variant="outline">Outline</span>
</div>
```

## Breadcrumb

```html
<nav class="breadcrumb" aria-label="Breadcrumb">
  <ol>
    <li><a href="#">Home</a></li>
    <li aria-hidden="true"><svg data-rtl-flip class="lucide lucide-chevron-right" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m9 18 6-6-6-6" /></svg></li>
    <li><a href="#">Components</a></li>
    <li aria-hidden="true"><svg data-rtl-flip class="lucide lucide-chevron-right" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m9 18 6-6-6-6" /></svg></li>
    <li><span aria-current="page">Breadcrumb</span></li>
  </ol>
</nav>
```

## Bubble

```html
<ol class="bubble-group mx-auto w-full max-w-sm py-12 [--color-primary:var(--primary)] [--color-primary-foreground:var(--primary-foreground)] [--color-secondary:var(--secondary)] [--color-secondary-foreground:var(--secondary-foreground)] [--primary:oklch(0.488_0.243_264.376)] dark:[--primary:oklch(0.424_0.199_265.638)] [--primary-foreground:oklch(0.97_0.014_254.604)] [--secondary:oklch(0.967_0.001_286.375)] dark:[--secondary:oklch(0.274_0.006_286.033)] [--secondary-foreground:oklch(0.21_0.006_285.885)] dark:[--secondary-foreground:oklch(0.985_0_0)]" role="list" aria-label="Conversation">
  <li class="flex min-w-0 flex-col">
    <p class="sr-only">You:</p>
    <div class="bubble" data-align="end">
      <p>Hey there! what's up?</p>
    </div>
  </li>
  <li class="flex min-w-0 flex-col mt-6">
    <p class="sr-only">Assistant:</p>
    <div class="bubble" data-variant="muted">
      <p>Hey! Want to see chat bubbles?</p>
    </div>
  </li>
  <li class="flex min-w-0 flex-col">
    <p class="sr-only">Assistant:</p>
    <div class="bubble" data-variant="muted">
      <p>I can group messages, switch sides, and keep the whole thread easy to scan.</p>
      <div role="img" aria-label="Reaction: thumbs up">
        <span>👍</span>
      </div>
    </div>
  </li>
  <li class="flex min-w-0 flex-col mt-6">
    <p class="sr-only">You:</p>
    <div class="bubble" data-align="end">
      <p>Sure. Hit me with your best demo.</p>
    </div>
  </li>
  <li class="flex min-w-0 flex-col mt-6">
    <p class="sr-only">Assistant:</p>
    <div class="bubble" data-variant="muted">
      <p>Yes. You are reading a demo that is demoing itself. Very meta. Very on-brand.</p>
      <div role="img" aria-label="Reactions: thumbs up, fire, eyes, and 2 more">
        <span>👍</span>
        <span>🔥</span>
        <span>👀</span>
        <span>+2</span>
      </div>
    </div>
  </li>
</ol>
```

## Button

```html
<div class="flex flex-wrap items-center gap-2">
  <button type="button" class="btn" data-variant="outline">Button</button>
  <button type="button" class="btn" data-variant="outline" data-size="icon" aria-label="Submit"><svg class="lucide lucide-arrow-up" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m5 12 7-7 7 7" /><path d="M12 19V5" /></svg></button>
</div>
```

## Button Group

```html
<div class="button-group" role="group" aria-label="Message actions">
  <button type="button" class="btn" data-variant="outline">Archive</button>
  <button type="button" class="btn" data-variant="outline">Report</button>
</div>
```

## Calendar

```html
<div class="calendar rounded-lg border" id="calendar-demo">
  <input hidden />
</div>
<script type="module">
const root = document.getElementById('calendar-demo');
basecoat.calendar(root, {
  defaultDate: new Date(), monthSelectorType: 'dropdown', shorthandCurrentMonth: true
});
</script>
```

## Card

```html
<div class="card">
  <header>
    <h2>Login to your account</h2>
    <p>Enter your email below to login to your account</p>
    <div class="card-action">
      <button type="button" class="btn" data-variant="link">Sign Up</button>
    </div>
  </header>
  <div>
    <form class="grid gap-6">
      <div class="grid gap-2">
        <label class="label" for="demo-card-email">Email</label>
        <input class="input" type="email" id="demo-card-email" placeholder="m@example.com" required />
      </div>
      <div class="grid gap-2">
        <div class="flex items-center">
          <label class="label" for="demo-card-password">Password</label>
          <a href="#" class="ms-auto inline-block text-sm underline-offset-4 hover:underline">Forgot your password?</a>
        </div>
        <input class="input" type="password" id="demo-card-password" required />
      </div>
    </form>
  </div>
  <footer class="flex-col gap-2">
    <button type="button" class="btn w-full">Login</button>
    <button type="button" class="btn w-full" data-variant="outline">Login with Google</button>
  </footer>
</div>
```

## Carousel

```html
<div class="carousel mx-auto w-full max-w-[12rem] sm:max-w-xs" role="region" aria-roledescription="carousel" aria-label="Numbered cards">
  <ul role="list" class="scrollbar gap-4" tabindex="0" aria-label="Slides">
    <li>
      <div class="card">
        <section class="flex aspect-square items-center justify-center p-6">
          <span class="text-4xl font-semibold">1</span>
        </section>
      </div>
    </li>
    <li>
      <div class="card">
        <section class="flex aspect-square items-center justify-center p-6">
          <span class="text-4xl font-semibold">2</span>
        </section>
      </div>
    </li>
    <li>
      <div class="card">
        <section class="flex aspect-square items-center justify-center p-6">
          <span class="text-4xl font-semibold">3</span>
        </section>
      </div>
    </li>
    <li>
      <div class="card">
        <section class="flex aspect-square items-center justify-center p-6">
          <span class="text-4xl font-semibold">4</span>
        </section>
      </div>
    </li>
    <li>
      <div class="card">
        <section class="flex aspect-square items-center justify-center p-6">
          <span class="text-4xl font-semibold">5</span>
        </section>
      </div>
    </li>
  </ul>
  <button type="button" class="btn absolute inset-y-0 -start-12 my-auto" data-variant="outline" data-size="icon-sm" aria-label="Previous slide" hidden>
    <svg class="rtl:rotate-180" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m15 18-6-6 6-6" /></svg>
  </button>
  <button type="button" class="btn absolute inset-y-0 -end-12 my-auto" data-variant="outline" data-size="icon-sm" aria-label="Next slide" hidden>
    <svg class="rtl:rotate-180" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m9 18 6-6-6-6" /></svg>
  </button>
</div>
```

## Chart

```html
<canvas id="chart-example-overview" aria-label="Visitors by device" role="img"></canvas>
<script type="module">
  basecoat.chart("#chart-example-overview", {
    "type": "line",
    "labelKey": "date",
    "legend": true,
    "data": [
      {
        "date": "Apr 1",
        "desktop": 222,
        "mobile": 150
      },
      {
        "date": "Apr 5",
        "desktop": 373,
        "mobile": 290
      },
      {
        "date": "Apr 9",
        "desktop": 59,
        "mobile": 110
      },
      {
        "date": "Apr 13",
        "desktop": 342,
        "mobile": 380
      },
      {
        "date": "Apr 17",
        "desktop": 446,
        "mobile": 360
      },
      {
        "date": "Apr 21",
        "desktop": 137,
        "mobile": 200
      },
      {
        "date": "Apr 25",
        "desktop": 215,
        "mobile": 250
      },
      {
        "date": "Apr 29",
        "desktop": 315,
        "mobile": 240
      },
      {
        "date": "May 3",
        "desktop": 247,
        "mobile": 190
      },
      {
        "date": "May 7",
        "desktop": 388,
        "mobile": 300
      },
      {
        "date": "May 11",
        "desktop": 335,
        "mobile": 270
      },
      {
        "date": "May 15",
        "desktop": 473,
        "mobile": 380
      },
      {
        "date": "May 19",
        "desktop": 235,
        "mobile": 180
      },
      {
        "date": "May 23",
        "desktop": 252,
        "mobile": 290
      },
      {
        "date": "May 27",
        "desktop": 420,
        "mobile": 460
      },
      {
        "date": "May 31",
        "desktop": 178,
        "mobile": 230
      },
      {
        "date": "Jun 4",
        "desktop": 439,
        "mobile": 380
      },
      {
        "date": "Jun 8",
        "desktop": 385,
        "mobile": 320
      },
      {
        "date": "Jun 12",
        "desktop": 492,
        "mobile": 420
      },
      {
        "date": "Jun 16",
        "desktop": 371,
        "mobile": 310
      },
      {
        "date": "Jun 20",
        "desktop": 408,
        "mobile": 450
      },
      {
        "date": "Jun 24",
        "desktop": 132,
        "mobile": 180
      },
      {
        "date": "Jun 28",
        "desktop": 149,
        "mobile": 200
      }
    ],
    "series": {
      "desktop": {
        "label": "Desktop",
        "color": "var(--chart-2)",
        "surface": "gradient",
        "dataset": {
          "borderWidth": 1.5,
          "fill": true,
          "tension": 0.35,
          "pointRadius": 0
        }
      },
      "mobile": {
        "label": "Mobile",
        "color": "var(--chart-1)",
        "surface": "gradient",
        "dataset": {
          "borderWidth": 1.5,
          "fill": true,
          "tension": 0.35,
          "pointRadius": 0
        }
      }
    },
    "options": {
      "interaction": {
        "mode": "index",
        "intersect": false
      },
      "scales": {
        "x": {
          "grid": {
            "display": false
          },
          "ticks": {
            "maxTicksLimit": 6
          }
        },
        "y": {
          "beginAtZero": true,
          "stacked": true,
          "ticks": {
            "display": false
          }
        }
      }
    }
  });
</script>
```

## Checkbox

```html
<div role="group" class="fieldset">
  <div role="group" class="field" data-orientation="horizontal">
    <input type="checkbox" id="terms-checkbox" name="terms-checkbox" class="input" />
    <label for="terms-checkbox">Accept terms and conditions</label>
  </div>
  <div role="group" class="field" data-orientation="horizontal">
    <input type="checkbox" id="terms-checkbox-2" name="terms-checkbox-2" class="input" checked />
    <section>
      <label for="terms-checkbox-2">Accept terms and conditions</label>
      <p>By clicking this checkbox, you agree to the terms.</p>
    </section>
  </div>
  <div role="group" class="field" data-orientation="horizontal" data-disabled="true">
    <input type="checkbox" id="toggle-checkbox" name="toggle-checkbox" class="input" disabled />
    <label for="toggle-checkbox">Enable notifications</label>
  </div>
  <label>
    <span class="field" data-orientation="horizontal">
      <input aria-labelledby="toggle-checkbox-2-label" aria-describedby="toggle-checkbox-2-description" type="checkbox" id="toggle-checkbox-2" name="toggle-checkbox-2" class="input" />
      <span>
        <strong id="toggle-checkbox-2-label">Enable notifications</strong>
        <span id="toggle-checkbox-2-description">You can enable or disable notifications at any time.</span>
      </span>
    </span>
  </label>
</div>
```

## Code Block

```html
<div class="code-block">
  <header>
    <span>index.html</span>
    <div>
      <button type="button" class="btn" data-variant="ghost" data-size="icon-xs" data-copy aria-label="Copy code" title="Copy code">
        <svg aria-hidden="true" class="lucide lucide-copy" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <rect width="14" height="14" x="8" y="8" rx="2" ry="2" /> <path d="M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2" /> </svg>
        <svg aria-hidden="true" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M20 6 9 17l-5-5" /> </svg>
      </button>
    </div>
  </header>
  <pre class="scrollbar" tabindex="0" aria-label="index.html"><code><span><span style="color:light-dark(#24292E, #E1E4E8);--shiki-light:#24292E;--shiki-dark:#E1E4E8">&#x3C;</span><span style="color:light-dark(#22863A, #85E89D);--shiki-light:#22863A;--shiki-dark:#85E89D">button</span><span style="color:light-dark(#6F42C1, #B392F0);--shiki-light:#6F42C1;--shiki-dark:#B392F0"> class</span><span style="color:light-dark(#24292E, #E1E4E8);--shiki-light:#24292E;--shiki-dark:#E1E4E8">=</span><span style="color:light-dark(#032F62, #9ECBFF);--shiki-light:#032F62;--shiki-dark:#9ECBFF">"btn"</span><span style="color:light-dark(#24292E, #E1E4E8);--shiki-light:#24292E;--shiki-dark:#E1E4E8">>Save&#x3C;/</span><span style="color:light-dark(#22863A, #85E89D);--shiki-light:#22863A;--shiki-dark:#85E89D">button</span><span style="color:light-dark(#24292E, #E1E4E8);--shiki-light:#24292E;--shiki-dark:#E1E4E8">></span></span></code></pre>
</div>
```

## Collapsible

```html
<div class="relative w-full">
  <h2 class="flex h-8 items-center px-4 text-sm font-semibold">Order #4189</h2>
  <div class="mt-2 flex items-center justify-between rounded-md border px-4 py-2 text-sm">
    <span class="text-muted-foreground">Status</span>
    <span class="font-medium">Shipped</span>
  </div>
  <details>
    <summary class="btn absolute end-4 top-0" data-variant="ghost" data-size="icon-sm" aria-label="Toggle details">
      <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="size-4" aria-hidden="true"><path d="m7 15 5 5 5-5" /><path d="m7 9 5-5 5 5" /></svg>
    </summary>
    <div class="mt-2 grid gap-2 text-sm">
      <div class="rounded-md border px-4 py-2">
        <p class="font-medium">Shipping address</p>
        <p class="text-muted-foreground">100 Market St, San Francisco</p>
      </div>
      <div class="rounded-md border px-4 py-2">
        <p class="font-medium">Items</p>
        <p class="text-muted-foreground">2x Studio Headphones</p>
      </div>
    </div>
  </details>
</div>
```

## Combobox

```html
<div id="framework-combobox" class="combobox">
  <input type="text" role="combobox" placeholder="Select a framework" autocomplete="off" autocorrect="off" spellcheck="false" aria-autocomplete="list" aria-expanded="false" aria-controls="framework-combobox-listbox" /><svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="combobox-trigger-icon"><path d="m6 9 6 6 6-6" /></svg>
  <div id="framework-combobox-popover" data-popover aria-hidden="true">
    <div role="listbox" id="framework-combobox-listbox" aria-orientation="vertical" data-empty="No items found.">
      <div role="option" data-value="Next.js">Next.js</div>
      <div role="option" data-value="SvelteKit">SvelteKit</div>
      <div role="option" data-value="Nuxt.js">Nuxt.js</div>
      <div role="option" data-value="Remix">Remix</div>
      <div role="option" data-value="Astro">Astro</div>
    </div>
  </div>
  <input type="hidden" name="framework" value="" />
</div>
```

## Command

```html
<div id="demo-command-standalone" class="command border">
  <header><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-search-icon lucide-search"><circle cx="11" cy="11" r="8" /><path d="m21 21-4.3-4.3" /></svg>
    <input type="text" id="demo-command-standalone-input" placeholder="Type a command or search..." autocomplete="off" autocorrect="off" spellcheck="false" aria-autocomplete="list" role="combobox" aria-label="Search commands" aria-expanded="true" aria-controls="demo-command-standalone-menu" />
  </header>
  <div role="listbox" aria-label="Commands" id="demo-command-standalone-menu" aria-orientation="vertical" data-empty="No results found.">
    <div role="group" aria-labelledby="suggestions">
      <span data-group-label aria-hidden="true" id="suggestions">Suggestions</span>
      <div role="option" data-filter="Calendar" data-keywords="date event schedule"><svg class="lucide lucide-calendar" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8 2v4" /><path d="M16 2v4" /><rect width="18" height="18" x="3" y="4" rx="2" /><path d="M3 10h18" /></svg>
        <span>Calendar</span>
      </div>
      <div role="option" data-filter="Search Emoji" data-keywords="emoji smile reaction"><svg class="lucide lucide-smile" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10" /><path d="M8 14s1.5 2 4 2 4-2 4-2" /><line x1="9" x2="9.01" y1="9" y2="9" /><line x1="15" x2="15.01" y1="9" y2="9" /></svg>
        <span>Search Emoji</span>
      </div>
      <div role="option" aria-disabled="true"><svg class="lucide lucide-calculator" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="16" height="20" x="4" y="2" rx="2" /><line x1="8" x2="16" y1="6" y2="6" /><line x1="16" x2="16" y1="14" y2="18" /><path d="M16 10h.01" /><path d="M12 10h.01" /><path d="M8 10h.01" /><path d="M12 14h.01" /><path d="M8 14h.01" /><path d="M12 18h.01" /><path d="M8 18h.01" /></svg>
        <span>Calculator</span>
      </div>
    </div>
    <hr aria-hidden="true" role="separator" />
    <div role="group" aria-labelledby="settings">
      <span data-group-label aria-hidden="true" id="settings">Settings</span>
      <div role="option" data-filter="Profile" data-keywords="user account"><svg class="lucide lucide-user" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 21v-2a4 4 0 0 0-4-4H9a4 4 0 0 0-4 4v2" /><circle cx="12" cy="7" r="4" /></svg>
        <span>Profile</span>
        <span data-shortcut>⌘P</span>
      </div>
      <div role="option" data-filter="Billing" data-keywords="invoice payment"><svg class="lucide lucide-credit-card" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect width="20" height="14" x="2" y="5" rx="2" /><line x1="2" x2="22" y1="10" y2="10" /></svg>
        <span>Billing</span>
        <span data-shortcut>⌘B</span>
      </div>
      <div role="option" data-filter="Settings" data-keywords="config preferences"><svg class="lucide lucide-settings" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9.671 4.136a2.34 2.34 0 0 1 4.659 0 2.34 2.34 0 0 0 3.319 1.915 2.34 2.34 0 0 1 2.33 4.033 2.34 2.34 0 0 0 0 3.831 2.34 2.34 0 0 1-2.33 4.033 2.34 2.34 0 0 0-3.319 1.915 2.34 2.34 0 0 1-4.659 0 2.34 2.34 0 0 0-3.32-1.915 2.34 2.34 0 0 1-2.33-4.033 2.34 2.34 0 0 0 0-3.831A2.34 2.34 0 0 1 6.35 6.051a2.34 2.34 0 0 0 3.319-1.915" /><circle cx="12" cy="12" r="3" /></svg>
        <span>Settings</span>
        <span data-shortcut>⌘S</span>
      </div>
    </div>
  </div>
</div>
```

## Context Menu

```html
<div class="context-menu w-full max-w-xs">
  <div id="context-trigger" tabindex="0" aria-controls="context-demo" class="flex aspect-video w-full items-center justify-center rounded-xl border border-dashed text-sm">Right click here</div>
  <div role="menu" id="context-demo" aria-labelledby="context-trigger" popover="manual" hidden class="w-48">
    <div role="group" aria-label="Navigation">
      <div role="menuitem"><span>Back</span><kbd>⌘[</kbd></div>
      <div role="menuitem" aria-disabled="true"><span>Forward</span><kbd>⌘]</kbd></div>
      <div role="menuitem"><span>Reload</span><kbd>⌘R</kbd></div>
    </div>
    <hr role="separator" />
    <div role="group" aria-label="Display">
      <div role="menuitemcheckbox" aria-checked="true"><span data-indicator aria-hidden="true"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5" /></svg></span><span>Show Bookmarks</span></div>
      <div role="menuitemcheckbox" aria-checked="false"><span data-indicator aria-hidden="true"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5" /></svg></span><span>Show Full URLs</span></div>
    </div>
    <hr role="separator" />
    <div role="group" aria-labelledby="context-people">
      <div data-group-label aria-hidden="true" id="context-people">People</div>
      <div role="menuitemradio" aria-checked="true"><span data-indicator aria-hidden="true"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5" /></svg></span><span>Pedro Duarte</span></div>
      <div role="menuitemradio" aria-checked="false"><span data-indicator aria-hidden="true"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 6 9 17l-5-5" /></svg></span><span>Colm Tuite</span></div>
    </div>
  </div>
</div>
```

## Data Table

```html
<div id="payments-demo" data-payments-example class="w-full space-y-4">
  <div class="flex items-center justify-between gap-4" data-table-controls inert>
    <input type="search" class="input max-w-sm" placeholder="Filter emails..." aria-label="Filter emails" aria-controls="payments-demo-table" />
    <div class="dropdown-menu">
      <button type="button" class="btn" data-variant="outline" aria-haspopup="menu" aria-expanded="false" aria-controls="payments-demo-columns">
        Columns
        <svg aria-hidden="true" class="lucide lucide-chevron-down" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="m6 9 6 6 6-6" /> </svg>
      </button>
      <div data-popover data-align="end" aria-hidden="true" class="w-44">
        <div role="menu" id="payments-demo-columns" aria-label="Visible columns">
          <button type="button" role="menuitemcheckbox" aria-checked="true" data-column="1">
            <span data-indicator><svg aria-hidden="true" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M20 6 9 17l-5-5" /> </svg></span>
            Status
          </button>
          <button type="button" role="menuitemcheckbox" aria-checked="true" data-column="2">
            <span data-indicator><svg aria-hidden="true" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M20 6 9 17l-5-5" /> </svg></span>
            Email
          </button>
          <button type="button" role="menuitemcheckbox" aria-checked="true" data-column="3">
            <span data-indicator><svg aria-hidden="true" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M20 6 9 17l-5-5" /> </svg></span>
            Amount
          </button>
        </div>
      </div>
    </div>
  </div>
  <div class="table-container rounded-md border">
    <table id="payments-demo-table" class="table" aria-label="Payments">
      <caption class="sr-only">Payments</caption>
      <thead>
        <tr>
          <th>
            <input type="checkbox" class="input" aria-label="Select visible rows" />
          </th>
          <th>Status</th>
          <th>
            <button type="button" class="btn" data-variant="ghost" data-size="sm" data-sort="2">
              Email
              <svg aria-hidden="true" class="lucide lucide-arrow-up-down" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="m21 16-4 4-4-4" /> <path d="M17 20V4" /> <path d="m3 8 4-4 4 4" /> <path d="M7 4v16" /> </svg>
            </button>
          </th>
          <th class="text-end">Amount</th>
          <th class="text-end"><span class="sr-only">Actions</span></th>
        </tr>
      </thead>
      <tbody>
        <tr data-payment-id="m5gr84i9">
          <td>
            <input type="checkbox" class="input" value="m5gr84i9" aria-label="Select ken99@example.com" />
          </td>
          <td class="capitalize">success</td>
          <td><bdi>ken99@example.com</bdi></td>
          <td class="text-end font-medium"><bdi>$316.00</bdi></td>
          <td class="text-end">
            <button type="button" class="btn" data-variant="ghost" data-size="icon-xs" data-copy-id data-tooltip="Copy ID" data-side="inline-start" aria-label="Copy ID for ken99@example.com">
              <svg aria-hidden="true" class="lucide lucide-copy" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <rect width="14" height="14" x="8" y="8" rx="2" ry="2" /> <path d="M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2" /> </svg>
              <svg aria-hidden="true" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M20 6 9 17l-5-5" /> </svg>
            </button>
          </td>
        </tr>
        <tr data-payment-id="3u1reuv4">
          <td>
            <input type="checkbox" class="input" value="3u1reuv4" aria-label="Select Abe45@example.com" />
          </td>
          <td class="capitalize">success</td>
          <td><bdi>Abe45@example.com</bdi></td>
          <td class="text-end font-medium"><bdi>$242.00</bdi></td>
          <td class="text-end">
            <button type="button" class="btn" data-variant="ghost" data-size="icon-xs" data-copy-id data-tooltip="Copy ID" data-side="inline-start" aria-label="Copy ID for Abe45@example.com">
              <svg aria-hidden="true" class="lucide lucide-copy" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <rect width="14" height="14" x="8" y="8" rx="2" ry="2" /> <path d="M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2" /> </svg>
              <svg aria-hidden="true" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M20 6 9 17l-5-5" /> </svg>
            </button>
          </td>
        </tr>
        <tr data-payment-id="derv1ws0">
          <td>
            <input type="checkbox" class="input" value="derv1ws0" aria-label="Select Monserrat44@example.com" />
          </td>
          <td class="capitalize">processing</td>
          <td><bdi>Monserrat44@example.com</bdi></td>
          <td class="text-end font-medium"><bdi>$837.00</bdi></td>
          <td class="text-end">
            <button type="button" class="btn" data-variant="ghost" data-size="icon-xs" data-copy-id data-tooltip="Copy ID" data-side="inline-start" aria-label="Copy ID for Monserrat44@example.com">
              <svg aria-hidden="true" class="lucide lucide-copy" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <rect width="14" height="14" x="8" y="8" rx="2" ry="2" /> <path d="M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2" /> </svg>
              <svg aria-hidden="true" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M20 6 9 17l-5-5" /> </svg>
            </button>
          </td>
        </tr>
        <tr data-payment-id="5kma53ae">
          <td>
            <input type="checkbox" class="input" value="5kma53ae" aria-label="Select Silas22@example.com" />
          </td>
          <td class="capitalize">success</td>
          <td><bdi>Silas22@example.com</bdi></td>
          <td class="text-end font-medium"><bdi>$874.00</bdi></td>
          <td class="text-end">
            <button type="button" class="btn" data-variant="ghost" data-size="icon-xs" data-copy-id data-tooltip="Copy ID" data-side="inline-start" aria-label="Copy ID for Silas22@example.com">
              <svg aria-hidden="true" class="lucide lucide-copy" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <rect width="14" height="14" x="8" y="8" rx="2" ry="2" /> <path d="M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2" /> </svg>
              <svg aria-hidden="true" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M20 6 9 17l-5-5" /> </svg>
            </button>
          </td>
        </tr>
        <tr data-payment-id="bhqecj4p">
          <td>
            <input type="checkbox" class="input" value="bhqecj4p" aria-label="Select carmella@example.com" />
          </td>
          <td class="capitalize">failed</td>
          <td><bdi>carmella@example.com</bdi></td>
          <td class="text-end font-medium"><bdi>$721.00</bdi></td>
          <td class="text-end">
            <button type="button" class="btn" data-variant="ghost" data-size="icon-xs" data-copy-id data-tooltip="Copy ID" data-side="inline-start" aria-label="Copy ID for carmella@example.com">
              <svg aria-hidden="true" class="lucide lucide-copy" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <rect width="14" height="14" x="8" y="8" rx="2" ry="2" /> <path d="M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2" /> </svg>
              <svg aria-hidden="true" class="lucide lucide-check" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M20 6 9 17l-5-5" /> </svg>
            </button>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
  <div class="flex flex-wrap items-center justify-between gap-3 text-sm" data-table-controls inert>
    <span class="text-muted-foreground" data-selection-count aria-live="polite">0 of 5 row(s) selected.</span>
    <div class="flex items-center gap-2">
      <span class="text-muted-foreground" data-page-count aria-live="polite">Page 1 of 2</span>
      <button type="button" class="btn" data-variant="outline" data-size="sm" data-previous>Previous</button>
      <button type="button" class="btn" data-variant="outline" data-size="sm" data-next>Next</button>
    </div>
  </div>
  <span role="status" class="sr-only"></span>
</div>
<style>
[data-payments-example] td.datatable-empty {
  height: 6rem;
  text-align: center;
}

[data-copy-id]:not([data-copied]) > svg:last-child,
[data-copy-id][data-copied] > svg:first-child { display: none; }

/* Reserve the first page until the table initializes. */
@media (scripting: enabled) {
  [data-payments-example]:has([data-table-controls][inert]) tbody tr:nth-child(3) { border-bottom-width: 0; }
  [data-payments-example]:has([data-table-controls][inert]) tbody tr:nth-child(n+4) { display: none; }
}
@media (scripting: none) {
  [data-payments-example] [data-table-controls] { display: none; }
}
</style>
```

## Date Picker

```html
<div class="date-picker field" data-stay-open>
  <input type="date" name="pick" hidden id="pick-value" />
  <div class="popover">
    <button class="btn w-full justify-between font-normal data-empty:text-muted-foreground" type="button" id="pick-trigger" data-variant="outline" aria-haspopup="dialog" aria-controls="pick-popup" aria-expanded="false"><span data-date-format="F J, Y">Pick a date</span><svg aria-hidden="true" class="size-4" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m6 9 6 6 6-6" /></svg></button>
    <div id="pick-popup" data-popover role="dialog" aria-label="Pick a date" aria-hidden="true" class="w-max max-w-[min(90vw,40rem)] p-0">
      <div class="calendar">
        <input hidden />
      </div>
    </div>
  </div>
</div>
```

## Dialog

```html
<button type="button" onclick="document.getElementById('demo-dialog-edit-profile').showModal()" class="btn" data-variant="outline">Open Dialog</button>
<dialog id="demo-dialog-edit-profile" class="dialog" aria-labelledby="demo-dialog-edit-profile-title" aria-describedby="demo-dialog-edit-profile-description" onpointerdown="this.dataset.backdropPress = event.target === this" onclick="if (event.target === this && this.dataset.backdropPress === 'true') this.close()">
  <div class="sm:max-w-sm">
    <header>
      <h2 id="demo-dialog-edit-profile-title">Edit profile</h2>
      <p id="demo-dialog-edit-profile-description">Make changes to your profile here. Click save when you're done.</p>
    </header>
    <section>
      <form class="grid gap-4">
        <div class="grid gap-3">
          <label class="label" for="demo-dialog-edit-profile-name">Name</label>
          <input class="input" type="text" value="Pedro Duarte" id="demo-dialog-edit-profile-name" autofocus />
        </div>
        <div class="grid gap-3">
          <label class="label" for="demo-dialog-edit-profile-username">Username</label>
          <input class="input" type="text" value="@peduarte" id="demo-dialog-edit-profile-username" />
        </div>
      </form>
    </section>
    <footer>
      <button type="button" class="btn" data-variant="outline" onclick="this.closest('dialog').close()">Cancel</button>
      <button type="button" class="btn" onclick="this.closest('dialog').close()">Save changes</button>
    </footer>
    <button type="button" class="btn" data-variant="ghost" data-size="icon-sm" aria-label="Close dialog" onclick="this.closest('dialog').close()"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="lucide lucide-x-icon lucide-x"><path d="M18 6 6 18" /><path d="m6 6 12 12" /></svg></button>
  </div>
</dialog>
```

## Direction

```html
<div class="card w-full max-w-sm" dir="rtl" lang="ar">
  <header>
    <h2>تسجيل الدخول إلى حسابك</h2>
    <p>أدخل بريدك الإلكتروني أدناه لتسجيل الدخول إلى حسابك</p>
    <div class="card-action">
      <button type="button" class="btn" data-variant="link">إنشاء حساب</button>
    </div>
  </header>
  <section>
    <form id="direction-login" class="flex flex-col gap-6" onsubmit="event.preventDefault()">
      <div class="grid gap-2">
        <label class="label" for="direction-email">البريد الإلكتروني</label>
        <input id="direction-email" class="input" type="email" name="email" placeholder="m@example.com" required />
      </div>
      <div class="grid gap-2">
        <div class="flex items-center">
          <label class="label" for="direction-password">كلمة المرور</label>
          <a href="#" class="ms-auto inline-block text-sm underline-offset-4 hover:underline">نسيت كلمة المرور؟</a>
        </div>
        <input id="direction-password" class="input" type="password" name="password" required />
      </div>
    </form>
  </section>
  <footer class="flex-col gap-2">
    <button type="submit" form="direction-login" class="btn w-full">تسجيل الدخول</button>
    <button type="button" class="btn w-full" data-variant="outline">تسجيل الدخول باستخدام Google</button>
  </footer>
</div>
```

## Drawer

```html
<button type="button" class="btn" data-variant="outline" onclick="document.getElementById('demo-drawer').showModal()">Open Drawer</button>
<dialog id="demo-drawer" class="drawer" aria-labelledby="demo-drawer-title" aria-describedby="demo-drawer-description">
  <div>
    <header class="mx-auto w-full max-w-sm">
      <h2 id="demo-drawer-title">Move Goal</h2>
      <p id="demo-drawer-description">Set your daily activity goal.</p>
    </header>
    <section class="px-4">
      <div class="mx-auto w-full max-w-sm">
        <div class="flex items-center justify-center gap-6">
          <button type="button" class="btn rounded-full" data-variant="outline" data-size="icon-sm" aria-label="Decrease"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14" /></svg></button>
          <div class="text-center">
            <div class="text-7xl font-bold">350</div>
            <div class="text-muted-foreground text-xs uppercase">Calories/day</div>
          </div>
          <button type="button" class="btn rounded-full" data-variant="outline" data-size="icon-sm" aria-label="Increase"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14" /><path d="M12 5v14" /></svg></button>
        </div>
      </div>
    </section>
    <footer class="mx-auto w-full max-w-sm">
      <button type="button" class="btn" onclick="this.closest('dialog').close()">Submit</button>
      <button type="button" class="btn" data-variant="outline" onclick="this.closest('dialog').close()">Cancel</button>
    </footer>
  </div>
</dialog>
```

## Dropdown Menu

```html
<div class="dropdown-menu">
  <button type="button" class="btn" data-variant="outline" id="account-trigger" aria-haspopup="menu" aria-expanded="false" aria-controls="account-menu">Open</button>
  <div data-popover data-align="center" aria-hidden="true" class="w-40">
    <div role="menu" id="account-menu" aria-labelledby="account-trigger">
      <div role="menuitem">Profile</div>
      <div role="menuitem">Settings</div>
      <hr role="separator" />
      <div role="menuitem">Log out</div>
    </div>
  </div>
</div>
```

## Empty

```html
<section class="empty">
  <header>
    <h2>No projects yet</h2>
    <p>Create a project to get started.</p>
  </header>
  <footer>
    <button type="button" class="btn">Create Project</button>
  </footer>
</section>
```

## Field

```html
<form>
  <div role="group" aria-label="Checkout fields" class="fieldset">
    <fieldset class="fieldset">
      <legend>Payment Method</legend>
      <p>All transactions are secure and encrypted</p>
      <div role="group" aria-label="Payment method fields">
        <div role="group" class="field">
          <label for="checkout-card-name">Name on Card</label>
          <input id="checkout-card-name" type="text" placeholder="Evil Rabbit" required />
        </div>
        <div role="group" class="field">
          <label for="checkout-card-number">Card Number</label>
          <input id="checkout-card-number" type="text" placeholder="1234 5678 9012 3456" aria-describedby="checkout-card-number-description" required />
          <p id="checkout-card-number-description">Enter your 16-digit card number</p>
        </div>
        <div class="grid grid-cols-3 gap-4">
          <div role="group" class="field">
            <label for="checkout-exp-month">Month</label>
            <select id="checkout-exp-month" class="select w-full">
              <option value="">MM</option>
              <option value="01">01</option>
              <option value="02">02</option>
              <option value="03">03</option>
              <option value="04">04</option>
              <option value="05">05</option>
              <option value="06">06</option>
              <option value="07">07</option>
              <option value="08">08</option>
              <option value="09">09</option>
              <option value="10">10</option>
              <option value="11">11</option>
              <option value="12">12</option>
            </select>
          </div>
          <div role="group" class="field">
            <label for="checkout-exp-year">Year</label>
            <select id="checkout-exp-year" class="select w-full">
              <option value="">YYYY</option>
              <option value="2024">2024</option>
              <option value="2025">2025</option>
              <option value="2026">2026</option>
              <option value="2027">2027</option>
              <option value="2028">2028</option>
              <option value="2029">2029</option>
            </select>
          </div>
          <div role="group" class="field">
            <label for="checkout-cvv">CVV</label>
            <input id="checkout-cvv" type="text" placeholder="123" required />
          </div>
        </div>
      </div>
    </fieldset>
    <div class="field-separator">
      <hr role="separator" />
    </div>
    <fieldset class="fieldset">
      <legend>Billing Address</legend>
      <p>The billing address associated with your payment method</p>
      <div role="group" class="field" data-orientation="horizontal">
        <input id="checkout-same-as-shipping" type="checkbox" checked />
        <label for="checkout-same-as-shipping" class="font-normal">Same as shipping address</label>
      </div>
    </fieldset>
    <fieldset class="fieldset">
      <div role="group" class="field">
        <label for="checkout-comments">Comments</label>
        <textarea id="checkout-comments" placeholder="Add any additional comments" rows="3"></textarea>
      </div>
    </fieldset>
    <div role="group" class="field" data-orientation="horizontal">
      <button type="submit" class="btn">Submit</button>
      <button type="button" class="btn" data-variant="outline">Cancel</button>
    </div>
  </div>
</form>
```

## Hover Card

```html
<div class="hover-card w-fit">
  <a href="https://github.com/hunvreus/basecoat" class="btn" data-variant="link">Hover Here</a>
  <div data-popover class="flex w-64 flex-col gap-0.5">
    <div class="font-semibold">Basecoat</div>
    <div>shadcn/ui components for any web stack, built with Tailwind CSS.</div>
    <div class="mt-1 text-xs text-muted-foreground">Open source · MIT License</div>
  </div>
</div>
```

## Input

```html
<input class="input" type="email" placeholder="Email" />
```

## Input Group

```html
<div class="input-group">
  <input type="text" placeholder="Search..." />
  <span data-align="start" aria-hidden="true"><svg class="lucide lucide-search" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m21 21-4.34-4.34" /><circle cx="11" cy="11" r="8" /></svg></span>
  <span data-align="end">12 results</span>
</div>
```

## Input OTP

```html
<div class="input-otp">
  <input class="input" type="text" name="code" aria-label="Four-digit PIN" inputmode="numeric" autocomplete="one-time-code" spellcheck="false" data-filter pattern="[0-9]+" maxlength="4" dir="ltr" />
  <div aria-hidden="true">
    <div>
      <span></span>
      <span></span>
      <span></span>
      <span></span>
    </div>
  </div>
</div>
```

## Item

```html
<div class="flex w-full flex-col gap-6">
  <article class="item" data-variant="outline">
    <section>
      <h2>Basic Item</h2>
      <p>A simple item with title and description.</p>
    </section>
    <div>
      <button class="btn" data-variant="outline" data-size="sm">Action</button>
    </div>
  </article>
  <a href="#" class="item" data-variant="outline" data-size="sm">
    <figure><svg class="lucide lucide-badge-check size-5" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3.85 8.62a4 4 0 0 1 4.78-4.77 4 4 0 0 1 6.74 0 4 4 0 0 1 4.78 4.78 4 4 0 0 1 0 6.74 4 4 0 0 1-4.77 4.78 4 4 0 0 1-6.75 0 4 4 0 0 1-4.78-4.77 4 4 0 0 1 0-6.76Z"/><path d="m9 12 2 2 4-4"/></svg></figure>
    <section><h2>Your profile has been verified.</h2></section>
    <div><svg class="lucide lucide-chevron-right size-4" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m9 18 6-6-6-6"/></svg></div>
  </a>
</div>
```

## Kbd

```html
<div class="flex flex-col items-center gap-4">
  <span class="inline-flex items-center gap-1">
    <kbd class="kbd">⌘</kbd>
    <kbd class="kbd">⇧</kbd>
    <kbd class="kbd">⌥</kbd>
    <kbd class="kbd">⌃</kbd>
  </span>
  <span class="inline-flex items-center gap-1">
    <kbd class="kbd">Ctrl</kbd>
    <span>+</span>
    <kbd class="kbd">B</kbd>
  </span>
</div>
```

## Label

```html
<label class="label gap-2">
  <input type="checkbox" class="input" />
  Accept terms and conditions
</label>
```

## Marker

```html
<div class="mx-auto w-full max-w-sm flex flex-col gap-8 py-12">
  <div class="marker">
    <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="6" x2="6" y1="3" y2="15"/><circle cx="18" cy="6" r="3"/><circle cx="6" cy="18" r="3"/><path d="M18 9a9 9 0 0 1-9 9"/></svg>
    <span>Switched to a new branch</span>
  </div>
  <div class="marker" role="status">
    <svg aria-hidden="true" class="animate-spin motion-reduce:animate-none" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12a9 9 0 1 1-6.219-8.56"/></svg>
    <span class="shimmer">Thinking...</span>
  </div>
  <div class="marker" data-variant="separator">
    <span>Conversation compacted</span>
  </div>
  <div class="marker">
    <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/></svg>
    <span>Explored 4 files</span>
  </div>
</div>
```

## Menubar

```html
<div class="menubar" role="menubar" aria-label="Application menu">
  <div role="none">
    <button type="button" role="menuitem" id="file-trigger" aria-haspopup="menu" aria-expanded="false" aria-controls="file-menu">File</button>
    <div id="file-menu" role="menu" aria-labelledby="file-trigger" data-popover data-align="center" aria-hidden="true" inert>
      <div role="menuitem">New Tab</div>
      <div role="menuitem">New Window</div>
    </div>
  </div>
  <div role="none">
    <button type="button" role="menuitem" id="edit-trigger" aria-haspopup="menu" aria-expanded="false" aria-controls="edit-menu" tabindex="-1">Edit</button>
    <div id="edit-menu" role="menu" aria-labelledby="edit-trigger" data-popover data-align="center" aria-hidden="true" inert>
      <div role="menuitem">Undo</div>
      <div role="menuitem">Redo</div>
    </div>
  </div>
</div>
```

## Message

```html
<div class="mx-auto grid w-full max-w-sm gap-6 pb-12">
  <ol role="list" aria-label="Conversation" class="mx-auto w-full max-w-sm pt-12 flex flex-col gap-6 [--color-primary:var(--primary)] [--color-primary-foreground:var(--primary-foreground)] [--color-secondary:var(--secondary)] [--color-secondary-foreground:var(--secondary-foreground)] [--primary:oklch(0.488_0.243_264.376)] dark:[--primary:oklch(0.424_0.199_265.638)] [--primary-foreground:oklch(0.97_0.014_254.604)] [--secondary:oklch(0.967_0.001_286.375)] dark:[--secondary:oklch(0.274_0.006_286.033)] [--secondary-foreground:oklch(0.21_0.006_285.885)] dark:[--secondary-foreground:oklch(0.985_0_0)]">
    <li class="message" data-align="end">
      <span class="avatar" aria-hidden="true">
        <img src="/assets/images/avatar-1.png" alt="" />
      </span>
      <div>
        <span class="sr-only">You</span>
        <div class="bubble">
          <p>Deploying to prod real quick.</p>
        </div>
      </div>
    </li>
    <li class="message">
      <span class="avatar" aria-hidden="true">
        <img src="/assets/images/avatar-2.png" alt="" />
      </span>
      <div>
        <span class="sr-only">Oliver</span>
        <div class="bubble" data-variant="muted">
          <p>It's 4:55 PM. On a Friday.</p>
        </div>
      </div>
    </li>
    <li class="message" data-align="end">
      <span class="avatar" aria-hidden="true">
        <img src="/assets/images/avatar-1.png" alt="" />
      </span>
      <div>
        <span class="sr-only">You</span>
        <div class="bubble">
          <p>It's a one-line change.</p>
        </div>
        <footer>Delivered</footer>
      </div>
    </li>
    <li class="message">
      <span class="avatar" aria-hidden="true">
        <img src="/assets/images/avatar-2.png" alt="" />
      </span>
      <div>
        <span class="sr-only">Oliver</span>
        <div class="bubble-group">
          <div class="bubble" data-variant="muted">
            <p>It's always a one-line change 😭.</p>
          </div>
          <div class="bubble" data-variant="muted">
            <p>Alright, let me take a look.</p>
            <div><span role="img" aria-label="Thumbs up">👍</span></div>
          </div>
        </div>
      </div>
    </li>
  </ol>
  <p class="marker" role="status">
    <span class="shimmer"><strong>Oliver</strong> is typing…</span>
  </p>
</div>
```

## Message Scroller

```html
<div id="conversation-demo">
  <section class="card h-140 gap-0 overflow-visible">
    <header class="border-b">
      <h2>New Chat</h2>
      <p>How can I help you today?</p>
      <button type="button" aria-label="Reset New Chat" class="btn card-action" data-size="icon" data-variant="outline" data-reset><svg aria-hidden="true" class="lucide lucide-rotate-cw" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M21 12a9 9 0 1 1-9-9c2.52 0 4.93 1 6.74 2.74L21 8" /> <path d="M21 3v5h-5" /> </svg></button>
    </header>
    <div class="relative min-h-0 min-w-0 flex-1 px-0">
      <section class="h-full overflow-y-auto overscroll-contain [overflow-anchor:none] [scrollbar-gutter:stable] [scrollbar-width:thin]" tabindex="0" aria-label="New Chat conversation" style="scroll-padding-block-start:64px">
        <div role="log" aria-label="Messages" aria-relevant="additions" class="flex min-h-full flex-col gap-6 p-4 [&>*]:min-w-0 [&>*]:shrink-0">
          <section class="empty">
            <header>
              <figure><svg aria-hidden="true" class="lucide lucide-message-circle-dashed" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M10.1 2.182a10 10 0 0 1 3.8 0" /> <path d="M13.9 21.818a10 10 0 0 1-3.8 0" /> <path d="M17.609 3.72a10 10 0 0 1 2.69 2.7" /> <path d="M2.182 13.9a10 10 0 0 1 0-3.8" /> <path d="M20.28 17.61a10 10 0 0 1-2.7 2.69" /> <path d="M21.818 10.1a10 10 0 0 1 0 3.8" /> <path d="M3.721 6.391a10 10 0 0 1 2.7-2.69" /> <path d="m6.163 21.117-2.906.85a1 1 0 0 1-1.236-1.169l.965-2.98" /> </svg></figure>
              <h3>Morning, Basecoat!</h3>
              <p>What are we working on today? Press send to start a new conversation</p>
            </header>
          </section>
        </div>
      </section>
      <button type="button" aria-label="Scroll to latest message" class="btn absolute start-1/2 bottom-4 -translate-x-1/2 rtl:translate-x-1/2 hidden:hidden" data-size="icon-sm" data-variant="secondary" hidden><svg aria-hidden="true" class="lucide lucide-arrow-down" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M12 5v14" /> <path d="m19 12-7 7-7-7" /> </svg></button>
    </div>
    <footer class="justify-between gap-2">
      <div class="input-group">
        <p data-prompt class="mx-3 my-2 h-10 line-clamp-2">I'm building a chat for our app and the scroll behavior is driving me nuts. Every time the AI streams a reply, the whole thread jumps around.</p>
        <div role="group" aria-label="Message actions" data-align="block-end">
          <div class="dropdown-menu">
            <button type="button" id="conversation-demo-menu-trigger" aria-label="Add files" aria-haspopup="menu" aria-expanded="false" aria-controls="conversation-demo-menu" class="btn" data-size="icon-sm" data-variant="outline"><svg aria-hidden="true" class="lucide lucide-plus" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="M5 12h14" /> <path d="M12 5v14" /> </svg></button>
            <div data-popover aria-hidden="true" data-side="top" class="w-44">
              <div role="menu" id="conversation-demo-menu" aria-labelledby="conversation-demo-menu-trigger">
                <button type="button" role="menuitem"><svg aria-hidden="true" class="lucide lucide-paperclip" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="m16 6-8.414 8.586a2 2 0 0 0 2.829 2.829l8.414-8.586a4 4 0 1 0-5.657-5.657l-8.379 8.551a6 6 0 1 0 8.485 8.485l8.379-8.551" /> </svg>Add Photos &amp; Files</button>
                <hr role="separator" />
                <button type="button" role="menuitem"><svg aria-hidden="true" class="lucide lucide-image" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <rect width="18" height="18" x="3" y="3" rx="2" ry="2" /> <circle cx="9" cy="9" r="2" /> <path d="m21 15-3.086-3.086a2 2 0 0 0-2.828 0L6 21" /> </svg>Create Image</button>
                <button type="button" role="menuitem"><svg aria-hidden="true" class="lucide lucide-telescope" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="m10.065 12.493-6.18 1.318a.934.934 0 0 1-1.108-.702l-.537-2.15a1.07 1.07 0 0 1 .691-1.265l13.504-4.44" /> <path d="m13.56 11.747 4.332-.924" /> <path d="m16 21-3.105-6.21" /> <path d="M16.485 5.94a2 2 0 0 1 1.455-2.425l1.09-.272a1 1 0 0 1 1.212.727l1.515 6.06a1 1 0 0 1-.727 1.213l-1.09.272a2 2 0 0 1-2.425-1.455z" /> <path d="m6.158 8.633 1.114 4.456" /> <path d="m8 21 3.105-6.21" /> <circle cx="12" cy="13" r="2" /> </svg>Deep Research</button>
                <button type="button" role="menuitem"><svg aria-hidden="true" class="lucide lucide-globe" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <circle cx="12" cy="12" r="10" /> <path d="M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20" /> <path d="M2 12h20" /> </svg>Web Search</button>
              </div>
            </div>
          </div>
          <button type="button" aria-label="Send" class="btn ms-auto" data-size="icon-sm" data-send><svg aria-hidden="true" class="lucide lucide-arrow-up" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" > <path d="m5 12 7-7 7 7" /> <path d="M12 19V5" /> </svg></button>
        </div>
      </div>
    </footer>
  </section>
  <p class="mt-4 text-center text-xs text-balance text-muted-foreground">Demo is read only. Press send to send messages.</p>
  <template>
    <article class="message" data-align="end" data-anchor>
      <div>
        <span class="sr-only">You:</span>
        <div class="bubble" data-variant="muted">
          <p>I'm building a chat for our app and the scroll behavior is driving me nuts. Every time the AI streams a reply, the whole thread jumps around.</p>
        </div>
      </div>
    </article>
    <article class="message">
      <div>
        <span class="sr-only">Assistant:</span>
        <div class="bubble" data-variant="ghost">
          <div class="space-y-3">
            <p>That's the classic streaming scroll problem. Check the scroll position before appending each token. If the reader is at the bottom, scroll to the new end, so users always see the latest text land in place.</p>
            <p>The important part: it only auto-scrolls while the reader is already at the bottom. The moment they scroll up to read something earlier, auto-scroll backs off and their position is preserved. You get smooth streaming without fighting the user's intent.</p>
          </div>
        </div>
      </div>
    </article>
    <article class="message" data-align="end" data-anchor>
      <div>
        <span class="sr-only">You:</span>
        <div class="bubble" data-variant="muted">
          <p>Okay, but when someone sends a new message the view still feels jarring — like the whole conversation reloads from the top.</p>
        </div>
      </div>
    </article>
    <article class="message">
      <div>
        <span class="sr-only">Assistant:</span>
        <div class="bubble" data-variant="ghost">
          <div class="space-y-3">
            <p>Mark a message with <code>data-anchor</code> on the turn that should settle near the top instead of blindly snapping to the document bottom.</p>
            <p>It also leaves a small peek of the previous exchange visible above the anchor, so context isn't lost. The reply starts in view without that disorienting jump you get from a plain overflow container.</p>
          </div>
        </div>
      </div>
    </article>
    <article class="message" data-align="end" data-anchor>
      <div>
        <span class="sr-only">You:</span>
        <div class="bubble" data-variant="muted">
          <p>And if they've scrolled up to re-read an older answer? I don't want to yank them back down.</p>
        </div>
      </div>
    </article>
    <article class="message">
      <div>
        <span class="sr-only">Assistant:</span>
        <div class="bubble" data-variant="ghost">
          <div class="space-y-3">
            <p>You won't. Auto-scroll only runs when the viewport is already pinned to the bottom, so scrolling up is a deliberate opt-out — their place in the thread stays put even as new tokens keep arriving below.</p>
            <p>When there is content they haven't seen yet, the jump button appears at the bottom of the viewport. One tap jumps them back to the newest message and re-engages auto-scroll. Same pattern as Slack or iMessage: quiet when you're caught up, helpful when you're not.</p>
          </div>
        </div>
      </div>
    </article>
    <article class="message" data-align="end" data-anchor>
      <div>
        <span class="sr-only">You:</span>
        <div class="bubble" data-variant="muted">
          <p>Last one — does this work with assistive tech?</p>
        </div>
      </div>
    </article>
    <article class="message">
      <div>
        <span class="sr-only">Assistant:</span>
        <div class="bubble" data-variant="ghost">
          <div class="space-y-3">
            <p>The transcript uses <code>role="log"</code> and <code>aria-relevant="additions"</code> by default, so screen readers announce new messages as they stream in.</p>
            <p>The scroll button is a real <code>&lt;button&gt;</code> with an sr-only label, and it's removed from the tab order when you're already at the bottom — no ghost focus stops.</p>
          </div>
        </div>
      </div>
    </article>
  </template>
</div>
<script>
{
  const card = document.getElementById('conversation-demo');
  const log = card.querySelector('[role="log"]');
  const viewport = log.parentElement;
  const latest = viewport.nextElementSibling;
  const atEnd = () => viewport.scrollHeight - viewport.clientHeight - viewport.scrollTop <= 2;
  function updateLatest() { latest.hidden = atEnd(); }
  function end() {
    log.style.minHeight = '';
    viewport.scrollTop = viewport.scrollHeight;
    updateLatest();
  }
  latest.onclick = end;
  viewport.addEventListener('scroll', updateLatest);
  function jump(item) {
    const offset = parseFloat(getComputedStyle(viewport).scrollPaddingBlockStart) || 0;
    const top = item.getBoundingClientRect().top - viewport.getBoundingClientRect().top + viewport.scrollTop - offset;
    log.style.minHeight = Math.max(0, top + viewport.clientHeight) + 'px';
    viewport.scrollTop = top;
    updateLatest();
  }
  requestAnimationFrame(() => { end(); });
  const queue = [...card.querySelector('template').content.children];
  const initial = [...log.children].map(node => node.cloneNode(true));
  const reset = card.querySelector('[data-reset]');
  let cursor = 0;
  function restore() {
    log.replaceChildren(...initial.map(node => node.cloneNode(true)));
    cursor = 0;
    requestAnimationFrame(() => { if (cursor === 0) end(); });
  }
  const send = card.querySelector('[data-send]');
  function update() {
    const busy = log.getAttribute('aria-busy') === 'true';
    send.disabled = busy || cursor >= queue.length;
    reset.disabled = busy;
    card.querySelector('[data-prompt]').textContent = queue[cursor]?.querySelector('.bubble').textContent.trim() || 'No messages queued. Reset the conversation.';
  }
  send.onclick = async () => {
    if (send.disabled) return;
    const turn = queue[cursor++].cloneNode(true);
    const reply = queue[cursor++].cloneNode(true);
    const body = reply.querySelector('.bubble');
    const full = body.firstElementChild;
    const text = [...body.querySelectorAll('p')].map(p => p.textContent).join('\n\n');
    const partial = document.createElement('p');
    partial.className = 'whitespace-pre-line';
    body.replaceChildren(partial);
    log.querySelector('.empty')?.remove();
    log.setAttribute('aria-busy', 'true');
    log.append(turn, reply);
    jump(turn);
    update();
    for (const token of text.match(/\S+\s*/g) || []) {
      if (!reply.isConnected) return;
      partial.append(token);
      await new Promise(resolve => setTimeout(resolve, 25));
    }
    body.replaceChildren(full);
    updateLatest();
    log.removeAttribute('aria-busy');
    update();
  };
  reset.onclick = () => {
    restore();
    update();
  };
  update();
}
</script>
```

## Native Select

```html
<select class="select w-full" aria-label="Fruit">
  <option value="">Select a fruit</option>
  <option value="apple">Apple</option>
  <option value="banana">Banana</option>
  <option value="blueberry">Blueberry</option>
  <option value="pineapple">Pineapple</option>
</select>
```

## Navigation Menu

```html
<nav class="navigation-menu" aria-label="Documentation">
  <ul>
    <li>
      <button type="button" aria-expanded="false" aria-controls="nav-docs">Get started <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="m6 9 6 6 6-6" /></svg></button>
      <div id="nav-docs" data-popover aria-hidden="true" inert>
        <ul>
          <li><a href="/introduction/">Introduction</a></li>
          <li><a href="/installation/">Installation</a></li>
        </ul>
      </div>
    </li>
    <li><a href="/templates/">Templates</a></li>
  </ul>
</nav>
```

## Pagination

```html
<nav aria-label="Pagination">
  <ul class="flex items-center gap-1">
    <li><a href="#" class="btn" data-variant="ghost" data-size="icon">1</a></li>
    <li><a href="#" class="btn" data-variant="outline" data-size="icon" aria-current="page">2</a></li>
    <li><a href="#" class="btn" data-variant="ghost" data-size="icon">3</a></li>
  </ul>
</nav>
```

## Popover

```html
<div id="demo-popover" class="popover">
  <button id="demo-popover-trigger" type="button" aria-expanded="false" aria-controls="demo-popover-popover" class="btn" data-variant="outline">Open popover</button>
  <div id="demo-popover-popover" data-popover aria-hidden="true" inert data-align="center" class="w-72">
    <header>
      <h4>Dimensions</h4>
      <p>Set the dimensions for the layer.</p>
    </header>
    <form class="grid gap-2" onsubmit="event.preventDefault()">
      <div class="grid grid-cols-3 items-center gap-4">
        <label class="label" for="demo-popover-width">Width</label>
        <input type="text" id="demo-popover-width" value="100%" class="input col-span-2 h-8" autofocus />
      </div>
      <div class="grid grid-cols-3 items-center gap-4">
        <label class="label" for="demo-popover-max-width">Max. width</label>
        <input type="text" id="demo-popover-max-width" value="300px" class="input col-span-2 h-8" />
      </div>
      <div class="grid grid-cols-3 items-center gap-4">
        <label class="label" for="demo-popover-height">Height</label>
        <input type="text" id="demo-popover-height" value="25px" class="input col-span-2 h-8" />
      </div>
      <div class="grid grid-cols-3 items-center gap-4">
        <label class="label" for="demo-popover-max-height">Max. height</label>
        <input type="text" id="demo-popover-max-height" value="none" class="input col-span-2 h-8" />
      </div>
    </form>
  </div>
</div>
```

## Progress

```html
<div id="progress-demo" class="progress" role="progressbar" aria-label="Loading" aria-valuenow="13" aria-valuemin="0" aria-valuemax="100">
  <span style="width: 13%"></span>
</div>
<script>
setTimeout(() => {
  const progress = document.getElementById("progress-demo");
  const indicator = progress?.querySelector("span");
  if (!progress || !indicator) return;
  progress.setAttribute("aria-valuenow", "66");
  indicator.style.width = "66%";
}, 500);
</script>
```

## Questionnaire

```html
<form class="questionnaire" id="questionnaire-demo">
  <output aria-label="Question progress"></output>
  <fieldset name="step-direction" data-required aria-describedby="demo-answer-error">
    <legend>What should the agent build next?</legend>
    <p>Choose a direction or describe another task.</p>
    <label>
      <input class="input" type="radio" name="direction" value="tool-calls" aria-keyshortcuts="A" />
      <span class="font-medium">Tool call timeline<small>Show what the agent ran and what came back.</small></span>
      <kbd aria-hidden="true">A</kbd>
    </label>
    <label>
      <input class="input" type="radio" name="direction" value="approvals" aria-keyshortcuts="B" />
      <span class="font-medium">Approval checkpoints<small>Ask before sensitive or destructive actions.</small></span>
      <kbd aria-hidden="true">B</kbd>
    </label>
    <label>
      <input class="input" type="radio" name="direction" value="handoffs" aria-keyshortcuts="C" />
      <span class="font-medium">Sub-agent handoffs<small>Make delegated work and results easier to follow.</small></span>
      <kbd aria-hidden="true">C</kbd>
    </label>
    <input class="input mt-2" name="direction-text" aria-label="Describe another feature…" placeholder="Describe another feature…" />
    <p id="demo-answer-error" role="alert" class="empty:hidden"></p>
  </fieldset>
  <fieldset name="step-signals" data-optional>
    <legend>What should every progress update include?</legend>
    <p>Select all that apply, or skip this question.</p>
    <label>
      <input class="input" type="checkbox" name="signals" value="progress" aria-keyshortcuts="A" />
      <span>Progress</span>
      <kbd aria-hidden="true">A</kbd>
    </label>
    <label>
      <input class="input" type="checkbox" name="signals" value="decisions" aria-keyshortcuts="B" />
      <span>Decisions</span>
      <kbd aria-hidden="true">B</kbd>
    </label>
    <label>
      <input class="input" type="checkbox" name="signals" value="risks" aria-keyshortcuts="C" />
      <span>Risks</span>
      <kbd aria-hidden="true">C</kbd>
    </label>
    <label>
      <input class="input" type="checkbox" name="signals" value="next step" aria-keyshortcuts="D" />
      <span>Next step</span>
      <kbd aria-hidden="true">D</kbd>
    </label>
  </fieldset>
  <fieldset name="step-timing">
    <legend>When should work begin?</legend>
    <p>Choose when the agent should begin the work.</p>
    <label>
      <input class="input" type="radio" name="timing" value="now" required aria-keyshortcuts="A" />
      <span>Start now</span>
      <kbd aria-hidden="true">A</kbd>
    </label>
    <label>
      <input class="input" type="radio" name="timing" value="next-cycle" aria-keyshortcuts="B" />
      <span>Next development cycle</span>
      <kbd aria-hidden="true">B</kbd>
    </label>
    <label>
      <input class="input" type="radio" name="timing" value="backlog" aria-keyshortcuts="C" />
      <span>Add it to the backlog</span>
      <kbd aria-hidden="true">C</kbd>
    </label>
  </fieldset>
  <footer>
    <button type="button" class="btn" data-variant="outline" data-previous>Previous</button>
    <div class="ms-auto flex items-center gap-2">
  <button type="button" class="btn" data-variant="outline" data-skip>Skip</button>
      <button type="button" class="btn" data-next>Next</button>
      <button type="submit" class="btn">Save plan</button>
    </div>
  </footer>
</form>
<script>
{
  const form = document.getElementById('questionnaire-demo');
  form.addEventListener('keydown', event => {
    if (event.altKey || event.ctrlKey || event.metaKey || event.target.matches('select, textarea, input:not([type=radio],[type=checkbox])')) return;
    const input = Array.from(form.querySelectorAll('fieldset:not([hidden]) input[aria-keyshortcuts]'))
      .find(input => input.getAttribute('aria-keyshortcuts') === event.key.toUpperCase());
    if (input) { event.preventDefault(); input.focus(); input.click(); }
  });
  function groupAnswered(step, report) {
    if (!step.hasAttribute('data-required')) return true;
    const inputs = Array.from(step.querySelectorAll('input'));
    if (inputs.some(input => input.matches('[type=radio], [type=checkbox]') ? input.checked : input.value.trim())) return true;
    if (report) {
      inputs[0].focus();
      step.querySelector('[role=alert]').textContent = 'Choose an answer before continuing.';
    }
    return false;
  }
  form.addEventListener('input', event => {
    const step = event.target.closest('fieldset[data-required]');
    if (step && groupAnswered(step, false)) step.querySelector('[role=alert]').textContent = '';
  });
  const steps = () => Array.from(form.querySelectorAll('fieldset:not(:disabled)'));
  const previous = form.querySelector('[data-previous]');
  const next = form.querySelector('[data-next]');
  const submit = form.querySelector('[type="submit"]');
  let current;
  // Reveal the relevant step before reporting its native validation errors.
  form.noValidate = true;
  function valid(step, report = false) {
    if (!groupAnswered(step, report)) return false;
    const invalid = step.querySelector(':invalid');
    if (invalid && report) invalid.reportValidity();
    return !invalid;
  }
  function show(step, focus = true) {
    current = step;
    const items = steps();
    const index = items.indexOf(step);
    for (const item of form.querySelectorAll('fieldset')) item.hidden = item !== step;
    previous.hidden = index === 0;
    next.hidden = index === items.length - 1;
    submit.hidden = !next.hidden;
    skip.hidden = !step.hasAttribute('data-optional');
    form.querySelector('[aria-label="Question progress"]').value = (index + 1) + " / " + items.length;
    if (focus) step.querySelector('input, textarea, select')?.focus({ preventScroll: true });
  }
  previous.onclick = () => show(steps()[steps().indexOf(current) - 1]);
  next.onclick = () => {
    if (valid(current, true)) show(steps()[steps().indexOf(current) + 1]);
  };
  form.addEventListener('keydown', event => {
    if (event.key === 'Enter' && event.target.matches('input') && !event.isComposing && !next.hidden) {
      event.preventDefault();
      next.click();
    }
  });
  const skip = form.querySelector('[data-skip]');
  skip.addEventListener('click', () => {
    for (const input of current.querySelectorAll('input')) {
      if (input.matches('[type="radio"], [type="checkbox"]')) input.checked = false;
      else input.value = '';
    }
    show(steps()[steps().indexOf(current) + 1]);
  });
  form.addEventListener('submit', event => {
    event.preventDefault();
    for (const step of steps()) {
      if (!valid(step)) { show(step); valid(step, true); return; }
    }
    const answers = new FormData(form);
    document.getElementById('toaster').toast({
      category: null,
      title: 'Agent plan saved',
      description: 'Direction: ' + ([answers.get('direction'), answers.get('direction-text')].filter(Boolean).join(', ') || 'None') + ' · ' +
        'Progress signals: ' + (answers.getAll('signals').join(', ') || 'None') + ' · ' +
        'Timing: ' + answers.get('timing'),
    });
  });
  show(steps()[0], false);
}
</script>
```

## Radio Group

```html
<div role="radiogroup" aria-label="View density" class="w-fit">
  <div class="flex items-center gap-3">
    <input type="radio" id="r1" name="radio-demo" value="default" class="input" />
    <label for="r1" class="label">Default</label>
  </div>
  <div class="flex items-center gap-3">
    <input type="radio" id="r2" name="radio-demo" value="comfortable" class="input" checked />
    <label for="r2" class="label">Comfortable</label>
  </div>
  <div class="flex items-center gap-3">
    <input type="radio" id="r3" name="radio-demo" value="compact" class="input" />
    <label for="r3" class="label">Compact</label>
  </div>
</div>
```

## Resizable

```html
<div class="resizable max-w-sm rounded-lg border" style="height: 200px">
  <div id="demo-one"><div class="flex h-full items-center justify-center p-6"><span class="font-semibold">One</span></div></div>
  <div role="separator" aria-label="One" aria-controls="demo-one"></div>
  <div class="resizable" style="--resizable-size: 25">
    <div id="demo-two"><div class="flex h-full items-center justify-center p-6"><span class="font-semibold">Two</span></div></div>
    <div role="separator" aria-label="Two" aria-controls="demo-two" aria-orientation="horizontal"></div>
    <div><div class="flex h-full items-center justify-center p-6"><span class="font-semibold">Three</span></div></div>
  </div>
</div>
```

## Scroll Area

```html
<div class="scrollbar mx-auto h-72 w-48 max-w-full overflow-y-auto rounded-md border" role="region" tabindex="0" aria-labelledby="scroll-area-tags">
  <div class="p-4">
    <h2 id="scroll-area-tags" class="mb-4 text-sm leading-none font-medium">Tags</h2>
    <ul class="space-y-2 pb-2 text-sm [&>li]:border-b [&>li]:pb-2">
      <li>v1.2.0-beta.50</li>
      <li>v1.2.0-beta.49</li>
      <li>v1.2.0-beta.48</li>
      <li>v1.2.0-beta.47</li>
      <li>v1.2.0-beta.46</li>
      <li>v1.2.0-beta.45</li>
      <li>v1.2.0-beta.44</li>
      <li>v1.2.0-beta.43</li>
      <li>v1.2.0-beta.42</li>
      <li>v1.2.0-beta.41</li>
      <li>v1.2.0-beta.40</li>
      <li>v1.2.0-beta.39</li>
      <li>v1.2.0-beta.38</li>
      <li>v1.2.0-beta.37</li>
      <li>v1.2.0-beta.36</li>
      <li>v1.2.0-beta.35</li>
      <li>v1.2.0-beta.34</li>
      <li>v1.2.0-beta.33</li>
      <li>v1.2.0-beta.32</li>
      <li>v1.2.0-beta.31</li>
      <li>v1.2.0-beta.30</li>
      <li>v1.2.0-beta.29</li>
      <li>v1.2.0-beta.28</li>
      <li>v1.2.0-beta.27</li>
      <li>v1.2.0-beta.26</li>
      <li>v1.2.0-beta.25</li>
      <li>v1.2.0-beta.24</li>
      <li>v1.2.0-beta.23</li>
      <li>v1.2.0-beta.22</li>
      <li>v1.2.0-beta.21</li>
      <li>v1.2.0-beta.20</li>
      <li>v1.2.0-beta.19</li>
      <li>v1.2.0-beta.18</li>
      <li>v1.2.0-beta.17</li>
      <li>v1.2.0-beta.16</li>
      <li>v1.2.0-beta.15</li>
      <li>v1.2.0-beta.14</li>
      <li>v1.2.0-beta.13</li>
      <li>v1.2.0-beta.12</li>
      <li>v1.2.0-beta.11</li>
      <li>v1.2.0-beta.10</li>
      <li>v1.2.0-beta.9</li>
      <li>v1.2.0-beta.8</li>
      <li>v1.2.0-beta.7</li>
      <li>v1.2.0-beta.6</li>
      <li>v1.2.0-beta.5</li>
      <li>v1.2.0-beta.4</li>
      <li>v1.2.0-beta.3</li>
      <li>v1.2.0-beta.2</li>
      <li>v1.2.0-beta.1</li>
    </ul>
  </div>
</div>
```

## Select

```html
<div id="select-demo" class="select" data-placeholder="Select a fruit">
  <button type="button" class="w-[180px]" id="select-demo-trigger" aria-label="Fruit" aria-haspopup="listbox" aria-expanded="false" aria-controls="select-demo-listbox">
    <span>Select a fruit</span>
    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m6 9 6 6 6-6" /></svg>
  </button>
  <div id="select-demo-popover" data-popover aria-hidden="true">
    <div role="listbox" id="select-demo-listbox" aria-orientation="vertical" aria-labelledby="select-demo-trigger">
      <div role="group" aria-labelledby="select-demo-fruits">
        <span data-group-label aria-hidden="true" id="select-demo-fruits">Fruits</span>
        <div role="option" data-value="apple">Apple</div>
        <div role="option" data-value="banana">Banana</div>
        <div role="option" data-value="blueberry">Blueberry</div>
        <div role="option" data-value="grapes">Grapes</div>
        <div role="option" data-value="pineapple">Pineapple</div>
      </div>
    </div>
  </div>
  <input type="hidden" name="select-demo-value" value="" />
</div>
```

## Separator

```html
<div class="flex flex-col gap-4 text-sm">
  <div class="flex flex-col gap-1.5">
    <div class="leading-none font-medium">Basecoat</div>
    <div class="text-muted-foreground">Tailwind components for any web stack</div>
  </div>
  <hr role="separator" />
  <div>A set of components you can drop into any HTML page, styled like shadcn/ui.</div>
</div>
```

## Sheet

```html
<button type="button" onclick="document.getElementById('sheet-profile').showModal()" class="btn" data-variant="outline">Open</button>
<dialog id="sheet-profile" class="sheet" data-side="right" aria-labelledby="sheet-profile-title" aria-describedby="sheet-profile-description">
  <div>
    <header>
      <h2 id="sheet-profile-title">Edit profile</h2>
      <p id="sheet-profile-description">Make changes to your profile here. Click save when you're done.</p>
    </header>
    <section class="px-4">
      <form id="sheet-profile-form" method="dialog" class="grid gap-6">
        <div class="grid gap-3">
          <label class="label" for="sheet-profile-name">Name</label>
          <input class="input" type="text" value="Pedro Duarte" id="sheet-profile-name" />
        </div>
        <div class="grid gap-3">
          <label class="label" for="sheet-profile-username">Username</label>
          <input class="input" type="text" value="@peduarte" id="sheet-profile-username" />
        </div>
      </form>
    </section>
    <footer>
      <button type="submit" form="sheet-profile-form" class="btn">Save changes</button>
      <button type="button" class="btn" data-variant="outline" onclick="this.closest('dialog').close()">Close</button>
    </footer>
    <button type="button" class="btn" data-variant="ghost" data-size="icon-sm" aria-label="Close sheet" onclick="this.closest('dialog').close()">
      <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="size-4" aria-hidden="true"><path d="M18 6 6 18" /><path d="m6 6 12 12" /></svg>
    </button>
  </div>
</dialog>
```

## Sidebar toggle

```html
<button type="button" class="btn" data-variant="outline" aria-controls="sidebar" onclick="document.getElementById('sidebar').toggle()">Toggle sidebar</button>
```

## Skeleton

```html
<div class="flex items-center gap-4">
  <div class="skeleton size-10 shrink-0 rounded-full"></div>
  <div class="grid flex-1 gap-2">
    <div class="skeleton h-4"></div>
    <div class="skeleton h-4 w-4/5"></div>
  </div>
</div>
```

## Slider

```html
<input
  type="range"
  aria-label="Level"
  class="input w-full"
  min="0"
  max="100"
  value="50"
/>
```

## Spinner

```html
<article class="item bg-muted/50 border-transparent">
  <figure><svg aria-label="Loading" role="status" class="animate-spin lucide lucide-loader-circle" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12a9 9 0 1 1-6.219-8.56" /></svg></figure>
  <section> <h2>Processing payment...</h2></section>
  <div class="tabular-nums text-sm">$100.00</div>
</article>
```

## Switch

```html
<div role="group" class="field" data-orientation="horizontal">
  <input type="checkbox" id="airplane-mode" role="switch" class="input" />
  <label for="airplane-mode">Airplane Mode</label>
</div>
```

## Table

```html
<div class="table-container">
  <table class="table">
    <caption>A list of your recent invoices.</caption>
    <thead>
      <tr>
        <th>Invoice</th>
        <th>Status</th>
        <th>Method</th>
        <th class="text-end">Amount</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td class="font-medium">INV001</td>
        <td>Paid</td>
        <td>Credit Card</td>
        <td class="text-end">$250.00</td>
      </tr>
      <tr>
        <td class="font-medium">INV002</td>
        <td>Pending</td>
        <td>PayPal</td>
        <td class="text-end">$150.00</td>
      </tr>
      <tr>
        <td class="font-medium">INV003</td>
        <td>Unpaid</td>
        <td>Bank Transfer</td>
        <td class="text-end">$350.00</td>
      </tr>
      <tr>
        <td class="font-medium">INV004</td>
        <td>Paid</td>
        <td>PayPal</td>
        <td class="text-end">$450.00</td>
      </tr>
      <tr>
        <td class="font-medium">INV005</td>
        <td>Paid</td>
        <td>Credit Card</td>
        <td class="text-end">$550.00</td>
      </tr>
      <tr>
        <td class="font-medium">INV006</td>
        <td>Pending</td>
        <td>Bank Transfer</td>
        <td class="text-end">$200.00</td>
      </tr>
      <tr>
        <td class="font-medium">INV007</td>
        <td>Unpaid</td>
        <td>Credit Card</td>
        <td class="text-end">$300.00</td>
      </tr>
    </tbody>
    <tfoot>
      <tr>
        <td colspan="3">Total</td>
        <td class="text-end">$2,250.00</td>
      </tr>
    </tfoot>
  </table>
</div>
```

## Tabs

```html
<div class="tabs w-full" id="demo-tabs-with-panels">
  <nav role="tablist" aria-label="Settings" aria-orientation="horizontal" class="w-full">
    <button type="button" role="tab" id="demo-tabs-with-panels-tab-1" aria-controls="demo-tabs-with-panels-panel-1" aria-selected="true" tabindex="0">Account</button>
    <button type="button" role="tab" id="demo-tabs-with-panels-tab-2" aria-controls="demo-tabs-with-panels-panel-2" aria-selected="false" tabindex="-1">Password</button>
  </nav>
  <div role="tabpanel" id="demo-tabs-with-panels-panel-1" aria-labelledby="demo-tabs-with-panels-tab-1" tabindex="0">
    <div class="card">
      <header>
        <h2>Account</h2>
        <p>Make changes to your account here. Click save when you're done.</p>
      </header>
      <section>
        <form class="grid gap-4">
          <div role="group" class="field">
            <label for="demo-tabs-account-name">Name</label>
            <input type="text" id="demo-tabs-account-name" value="Pedro Duarte" />
          </div>
          <div role="group" class="field">
            <label for="demo-tabs-account-username">Username</label>
            <input type="text" id="demo-tabs-account-username" value="@peduarte" />
          </div>
        </form>
      </section>
      <footer>
        <button type="button" class="btn">Save changes</button>
      </footer>
    </div>
  </div>
  <div role="tabpanel" id="demo-tabs-with-panels-panel-2" aria-labelledby="demo-tabs-with-panels-tab-2" tabindex="0" hidden>
    <div class="card">
      <header>
        <h2>Password</h2>
        <p>Change your password here. After saving, you'll be logged out.</p>
      </header>
      <section>
        <form class="grid gap-4">
          <div role="group" class="field">
            <label for="demo-tabs-password-current">Current password</label>
            <input type="password" id="demo-tabs-password-current" />
          </div>
          <div role="group" class="field">
            <label for="demo-tabs-password-new">New password</label>
            <input type="password" id="demo-tabs-password-new" />
          </div>
        </form>
      </section>
      <footer>
        <button type="button" class="btn">Save password</button>
      </footer>
    </div>
  </div>
</div>
```

## Textarea

```html
<textarea class="textarea" placeholder="Type your message here"></textarea>
```

## Theme Switcher

```html
<button type="button" data-tooltip="Toggle dark mode" data-side="bottom" onclick="window.basecoat.theme.toggle()" class="btn" data-variant="outline" data-size="icon-sm">
  <span class="sr-only dark:hidden">Switch to dark mode</span>
  <span class="sr-only hidden dark:inline">Switch to light mode</span>
  <span class="hidden dark:block"><svg aria-hidden="true" class="lucide lucide-sun" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="4" /><path d="M12 2v2" /><path d="M12 20v2" /><path d="m4.93 4.93 1.41 1.41" /><path d="m17.66 17.66 1.41 1.41" /><path d="M2 12h2" /><path d="M20 12h2" /><path d="m6.34 17.66-1.41 1.41" /><path d="m19.07 4.93-1.41 1.41" /></svg></span>
  <span class="block dark:hidden"><svg aria-hidden="true" class="lucide lucide-moon" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20.985 12.486a9 9 0 1 1-9.473-9.472c.405-.022.617.46.402.803a6 6 0 0 0 8.268 8.268c.344-.215.825-.004.803.401" /></svg></span>
</button>
```

## Toast

```html
<button type="button" class="btn" data-variant="outline" onclick="document.getElementById('toaster').toast({ category: null, title: 'Event created', description: 'Sunday, December 3 at 9:00 AM', action: { label: 'Undo' } })">Show Toast</button>
<ol id="toaster" class="toaster" role="list" aria-label="Notifications"></ol>
```

## Toggle

```html
<label class="btn has-checked:[&_svg]:fill-current" data-variant="outline" data-size="sm">
  <input type="checkbox" name="toggle" value="bookmark" />
  <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m19 21-7-4-7 4V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2Z" /></svg>
  Bookmark
</label>
```

## Toggle Group

```html
<fieldset>
  <legend class="sr-only">Text formatting</legend>
  <div class="flex gap-2">
    <label class="btn" data-variant="outline" data-size="icon">
      <input type="checkbox" name="toggle-group-1" value="bold" aria-label="Bold" />
      <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 12h9a4 4 0 0 1 0 8H6V4h8a4 4 0 0 1 0 8" /></svg>
    </label>
    <label class="btn" data-variant="outline" data-size="icon">
      <input type="checkbox" name="toggle-group-1" value="italic" aria-label="Italic" />
      <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M19 4h-9M14 20H5M15 4 9 20" /></svg>
    </label>
    <label class="btn" data-variant="outline" data-size="icon">
      <input type="checkbox" name="toggle-group-1" value="underline" aria-label="Underline" />
      <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 4v6a6 6 0 0 0 12 0V4M4 20h16" /></svg>
    </label>
  </div>
</fieldset>
```

## Tooltip

```html
<button type="button" class="btn" data-variant="outline" data-tooltip="Save a copy">Add to library</button>
```

## Trace

```html
<ol role="list" aria-label="Conversation" class="mx-auto grid w-full max-w-sm gap-4 py-6 text-sm">
  <li class="message" data-align="end">
    <div>
      <span class="sr-only">You</span>
      <div class="bubble" data-variant="muted">
        <p>Why does pnpm install fail in CI?</p>
      </div>
    </div>
  </li>
  <li class="message">
    <div>
      <span class="sr-only">Assistant</span>
      <ol role="list" aria-label="Activity" class="trace">
        <li>
          <details>
            <summary class="trace-line">
              <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10" /><path d="m9 12 2 2 4-4" /></svg>
              <span>Thought for 5s</span>
            </summary>
            <div>
              <p>Compare the manifest and lockfile from the last commit to explain the CI install failure.</p>
            </div>
          </details>
        </li>
        <li>
          <details>
            <summary class="trace-line">
              <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 19h8" /><path d="m4 17 6-6-6-6" /></svg>
              <span>Ran pnpm --version</span>
            </summary>
            <div>
              <div class="code-block" data-size="sm">
                <pre class="scrollbar"><code>10.18.0</code></pre>
              </div>
            </div>
          </details>
        </li>
        <li>
          <details>
            <summary class="trace-line">
              <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 19h8" /><path d="m4 17 6-6-6-6" /></svg>
              <span>Ran git diff --stat HEAD~1</span>
            </summary>
            <div>
              <div class="code-block" data-size="sm">
                <pre role="region" tabindex="0" class="scrollbar" aria-label="Commit diff statistics"><code>package.json | 2 +-</code></pre>
              </div>
            </div>
          </details>
        </li>
        <li>
          <details open>
            <summary class="trace-line text-destructive hover:text-destructive">
              <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 19h8" /><path d="m4 17 6-6-6-6" /></svg>
              <span>Failed to run pnpm install --frozen-lockfile</span>
            </summary>
            <div>
              <div class="code-block" data-size="sm">
                <pre role="region" tabindex="0" class="scrollbar" aria-label="Frozen lockfile install error"><code>ERR_PNPM_OUTDATED_LOCKFILE: pnpm-lock.yaml is out of sync with package.json.</code></pre>
              </div>
            </div>
          </details>
        </li>
        <li>
          <details>
            <summary class="trace-line">
              <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10" /><path d="M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20" /><path d="M2 12h20" /></svg>
              <span>Used 2 sources</span>
            </summary>
            <div>
              <ol role="list" aria-label="Activity" class="trace">
                <li>
                  <a class="trace-line" href="https://pnpm.io/cli/install#--frozen-lockfile">
                    <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10" /><path d="M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20" /><path d="M2 12h20" /></svg>
                    <span>pnpm install</span>
                    <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M7 7h10v10" /><path d="M7 17 17 7" /></svg>
                  </a>
                </li>
                <li>
                  <a class="trace-line" href="https://pnpm.io/continuous-integration">
                    <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10" /><path d="M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20" /><path d="M2 12h20" /></svg>
                    <span>Continuous Integration</span>
                    <svg aria-hidden="true" xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M7 7h10v10" /><path d="M7 17 17 7" /></svg>
                  </a>
                </li>
              </ol>
            </div>
          </details>
        </li>
      </ol>
      <p>The last commit changed a dependency without updating the lockfile. Run pnpm install locally and commit the updated lockfile.</p>
    </div>
  </li>
</ol>
```

## Typography

```html
<article class="typeset w-full max-w-2xl">
  <h1>Platform sync: week 27</h1>
  <p><em>July 3, 2026 · 25 min · recording available</em></p>
  <h2>Decisions</h2>
  <ul>
    <li>Ship the streaming endpoint behind a flag on Tuesday.</li>
    <li>Adopt cursor pagination for the activity feed.</li>
    <li>Postpone the queue migration until it solves a current failure.</li>
  </ul>
  <h2>Action items</h2>
  <ul class="contains-task-list">
    <li class="task-list-item">
      <input type="checkbox" checked disabled />
      Add the kill switch
    </li>
    <li class="task-list-item">
      <input type="checkbox" disabled />
      Publish the latency dashboard
    </li>
  </ul>
  <blockquote>
    <p>If an alert fires twelve times and is actioned zero times, it is a screensaver.</p>
  </blockquote>
</article>
```
