# MyPlant - Plant Watering System

A simple and intuitive app to track and manage your plant watering routines. Never forget to water your plants again!

## Overview

MyPlant helps you keep track of when to water each of your plants based on their specific needs. The app organizes your plants by type and provides reminders and watering schedules for optimal plant health.

## Features

- **Plant Management**: Add and organize different types of plants
- **Watering Schedules**: Set custom watering frequencies for each plant type
- **Reminders**: Get notifications when it's time to water your plants
- **Watering Log**: Track your watering history to monitor plant health
- **Plant Types Support**: Includes common houseplants with recommended watering schedules

## Supported Plant Types & Watering Schedules

| Plant Type | Watering Frequency | Additional Notes |
|---|---|---|
| **Succulents** | Every 2-3 weeks | Let soil dry out between waterings |
| **Cacti** | Every 4-6 weeks | Minimal water needed; water less in winter |
| **Pothos (Devil's Ivy)** | Weekly | Keep soil consistently moist but not waterlogged |
| **Snake Plant** | Every 2-3 weeks | Drought tolerant; prefers dry conditions |
| **Spider Plant** | 1-2 times per week | Prefers evenly moist soil |
| **Monstera** | Weekly | Allow top soil to dry slightly between waterings |
| **ZZ Plant** | Every 2-3 weeks | Very drought tolerant; minimal care needed |
| **Fern** | 2-3 times per week | Prefers consistently moist soil |
| **Orchid** | Once weekly | Special orchid bark; airflow is important |
| **Aloe Vera** | Every 3-4 weeks | Drought resistant; avoid overwatering |

## Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/plant-watering-system.git

# Navigate to project directory
cd plant-watering-system

# Install dependencies
npm install

# Start the application
npm start
```

## Usage

1. **Add a Plant**: Click "Add Plant" to create a new plant entry
2. **Select Plant Type**: Choose from the list of supported plants or create a custom type
3. **Set Location**: Record where the plant is located in your home
4. **View Schedule**: Check when your plant needs to be watered next
5. **Log Watering**: Mark plants as watered with a quick tap
6. **Check History**: Review your watering history anytime

## Project Structure

```
plant-watering-system/
├── README.md
├── src/
│   ├── components/
│   ├── pages/
│   ├── utils/
│   └── App.js
├── public/
├── package.json
└── .gitignore
```

## Technologies (Planned)

- React (or Vue.js)
- Firebase/Supabase for backend
- Local storage for offline support
- Express.js for API (optional)

## Future Enhancements

- [ ] Mobile app version (React Native)
- [ ] Push notifications for watering reminders
- [ ] Photo gallery for each plant
- [ ] Watering tips and care guides
- [ ] Plant health analytics and insights
- [ ] Multi-user support (family members)
- [ ] Weather integration for automatic adjustments
- [ ] Plant growth tracking and milestones

## Contributing

Feel free to fork this project and submit pull requests for any improvements!

## License

MIT License - feel free to use this project as you wish.