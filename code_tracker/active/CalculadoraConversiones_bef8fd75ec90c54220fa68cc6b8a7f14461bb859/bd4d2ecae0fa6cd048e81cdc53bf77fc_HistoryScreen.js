àimport { useEffect, useState } from 'react';
import { Alert, FlatList, StyleSheet, Text, TouchableOpacity, View } from 'react-native';
import { clearHistory, getHistory } from '../utils/storage';

export default function HistoryScreen({ route }) {
  const { user } = route.params || {};
  const [history, setHistory] = useState([]);

  useEffect(() => {
    if (user && user.name) {
      loadHistory();
    }
  }, [user]);

  const loadHistory = async () => {
    const data = await getHistory(user.name);
    setHistory(data);
  };

  const handleClear = async () => {
    Alert.alert(
      "Borrar Historial",
      "¬øEst√°s seguro de que quieres borrar todo el historial?",
      [
        { text: "Cancelar", style: "cancel" },
        {
          text: "Borrar",
          style: "destructive",
          onPress: async () => {
            await clearHistory(user.name);
            loadHistory();
          }
        }
      ]
    );
  };

  const renderItem = ({ item }) => (
    <View style={styles.item}>
      <View style={styles.itemHeader}>
        <Text style={styles.date}>{new Date(item.date).toLocaleDateString()} {new Date(item.date).toLocaleTimeString()}</Text>
        <Text style={styles.type}>{item.type}</Text>
      </View>
      <Text style={styles.conversion}>
        {item.value} {item.from} ‚ûî <Text style={styles.result}>{item.result} {item.to}</Text>
      </Text>
    </View>
  );

  return (
    <View style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.title}>Historial de {user?.name}</Text>
        {history.length > 0 && (
          <TouchableOpacity onPress={handleClear} style={styles.clearButton}>
            <Text style={styles.clearText}>Borrar</Text>
          </TouchableOpacity>
        )}
      </View>

      {history.length === 0 ? (
        <View style={styles.emptyContainer}>
          <Text style={styles.emptyText}>No hay conversiones guardadas.</Text>
        </View>
      ) : (
        <FlatList
          data={history}
          keyExtractor={(item, index) => index.toString()}
          renderItem={renderItem}
          contentContainerStyle={styles.list}
        />
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#f9f9f9',
  },
  header: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    padding: 20,
    backgroundColor: '#fff',
    borderBottomWidth: 1,
    borderBottomColor: '#eee',
  },
  title: {
    fontSize: 20,
    fontWeight: 'bold',
    color: '#333',
  },
  clearButton: {
    padding: 5,
  },
  clearText: {
    color: '#FF5252',
    fontWeight: 'bold',
  },
  list: {
    padding: 15,
  },
  item: {
    backgroundColor: '#fff',
    padding: 15,
    borderRadius: 10,
    marginBottom: 10,
    shadowColor: "#000",
    shadowOpacity: 0.05,
    shadowOffset: { width: 0, height: 1 },
    elevation: 2,
  },
  itemHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    marginBottom: 5,
  },
  date: {
    fontSize: 12,
    color: '#999',
  },
  type: {
    fontSize: 12,
    fontWeight: 'bold',
    color: '#4CAF50',
  },
  conversion: {
    fontSize: 16,
    color: '#333',
  },
  result: {
    fontWeight: 'bold',
    color: '#00796b',
  },
  emptyContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
  },
  emptyText: {
    color: '#999',
    fontSize: 16,
  },
});Ô *cascade08Ô¯*cascade08¯˚ *cascade08˚£*cascade08£Ô *cascade08Ôè*cascade08èü *cascade08ü¶*cascade08¶¨ *cascade08¨∞*cascade08∞˛ *cascade08˛á*cascade08áÄ *cascade08Äâ*cascade08âø *cascade08ø¬*cascade08¬ƒ *cascade08ƒ∆*cascade08∆« *cascade08«…*cascade08…  *cascade08 À*cascade08Àà *cascade08"(bef8fd75ec90c54220fa68cc6b8a7f14461bb8592Wfile:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones/src/screens/HistoryScreen.js::file:///c:/Users/chayg/Proyecto1.0/CalculadoraConversiones