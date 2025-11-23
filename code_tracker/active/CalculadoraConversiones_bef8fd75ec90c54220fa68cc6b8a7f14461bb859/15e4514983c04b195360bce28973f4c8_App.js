¤import { NavigationContainer } from '@react-navigation/native';
import { createStackNavigator } from '@react-navigation/stack';
import HistoryScreen from './src/screens/HistoryScreen';
import HomeScreen from './src/screens/HomeScreen';
import LoginScreen from './src/screens/LoginScreen';

const Stack = createStackNavigator();

export default function App() {
  return (
    <NavigationContainer>
      <Stack.Navigator initialRouteName="Login" screenOptions={{ headerShown: false }}>
        <Stack.Screen name="Login" component={LoginScreen} />
        <Stack.Screen name="Home" component={HomeScreen} />
        <Stack.Screen name="History" component={HistoryScreen} options={{ headerShown: true, title: 'Historial' }} />
      </Stack.Navigator>
    </NavigationContainer>
  );
}
¤*cascade08"(bef8fd75ec90c54220fa68cc6b8a7f14461bb8592Afile:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones/App.js::file:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones