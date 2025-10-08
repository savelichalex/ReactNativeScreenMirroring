import { useEffect } from 'react';
import { StyleSheet, Text, View } from 'react-native';

export function ExternalScreen() {
  useEffect(() => {
    console.log('ExternalScreen mounted');

    return () => {
      console.log('ExternalScreen unmounted');
    };
  }, []);
  return (
    <View style={styles.container}>
      <Text style={styles.label}>Hello from External Screen</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: 'red',
    alignItems: 'center',
    justifyContent: 'center',
  },
  label: {
    color: 'white',
    fontSize: 30,
    fontWeight: 'bold',
    textAlign: 'center',
    margin: 20,
  },
});
