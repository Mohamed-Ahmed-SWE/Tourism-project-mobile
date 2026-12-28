# Massar: Tourism Mobile App

A Flutter app for visiting tourist places in Egypt. A tourist finds a place, adds a ticket to the cart and keeps it on the phone. The staff at the gate scan the ticket's QR code.

The app gets its data from the [Tourism website](https://github.com/Mohamed-Ahmed-SWE/Tourism), which is made with Laravel.

This is a fork of [Ali13Yassin/Tourism-project-mobile](https://github.com/Ali13Yassin/Tourism-project-mobile).

| Places | One place | Cart |
|---|---|---|
| ![List of places](docs/screenshots/attractions.png) | ![Page of one place](docs/screenshots/details.png) | ![Cart](docs/screenshots/cart.png) |

| My tickets | Ticket with its QR code |
|---|---|
| ![Tickets](docs/screenshots/tickets.png) | ![Ticket](docs/screenshots/ticket-qr.png) |

The pictures are from the app in a browser, with sample data.

## Features

- Log in
- Places with pictures, search and filters
- Articles and reviews
- A cart with the date, time and ticket type
- Tickets with a QR code
- For the staff: scan a ticket and see if it is valid, and for how many guests
- The server address can be changed from the settings page

## Technologies

Flutter, Dart, GetX, Dio, GetStorage, mobile_scanner, flutter_map

## How to run

You need [Flutter](https://docs.flutter.dev/get-started/install) and the Tourism website running.

1. Start the website so that the phone can reach it:

   ```bash
   php artisan serve --host 0.0.0.0
   ```

2. Start the app:

   ```bash
   git clone https://github.com/Mohamed-Ahmed-SWE/Tourism-project-mobile.git
   cd Tourism-project-mobile/getx_practice
   flutter pub get
   flutter run
   ```

3. On the login page press **Change** and write the address of the website. On the Android emulator it is `http://10.0.2.2:8000`. On a real phone use the IP address of your computer, such as `http://192.168.1.10:8000`.

## Tests

```bash
cd getx_practice
flutter test
```

## Folders

Everything is in `getx_practice/lib`:

| Folder | What is in it |
|---|---|
| `screens` | The pages |
| `controllers` | The logic of each page |
| `services` | The API calls and the server address |
| `models`, `responses` | The data that comes from the server |

## Not finished yet

- The **Register** page does not send the data yet. New users can register on the website.
- The **Find** button on the **Book now** page does nothing yet. Use **Add to Cart**.

## Team

- Mohamed Ahmed
- Zyad Ashraf
- Sana Elsayed
- Ali Yassin

## What I fixed in this fork

- **Pictures:** the pictures of the places, articles, cart and tickets show with any server address.
- **Loading:** the loading screen closes even when a message is open over it.
- **Ticket check:** the staff see the number of guests and the guest type after they scan a QR code.
- **Date and time:** the page shows the date and time that you choose.
- **Login token:** the app no longer writes it in the log.
- **Tests:** added tests for loading, the QR code and the ticket check.
