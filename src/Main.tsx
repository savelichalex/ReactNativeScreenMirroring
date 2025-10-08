import { Pressable, StyleSheet, Text, View, NativeModules } from 'react-native';
import OrganicExternalScreenModule from './OrganicExternalScreen/OrganicExternalScreenModule';
import { useEffect, useState } from 'react';
import { OrganicExternalScreenModuleEventsMap } from './OrganicExternalScreen/OrganicExternalScreenModule.types';

export function Main() {
  const [scenesPool, setScenesPool] = useState(
    OrganicExternalScreenModule.scenesPool,
  );

  useEffect(() => {
    const isFabricEnabled = global?.nativeFabricUIManager != null;
    const isTurboModuleEnabled = !!NativeModules?.TurboModuleRegistry;

    console.log('Fabric:', isFabricEnabled);
    console.log('TurboModules:', isTurboModuleEnabled);
  }, []);

  useEffect(() => {
    const listener = () => {
      setScenesPool(OrganicExternalScreenModule.scenesPool);
    };
    OrganicExternalScreenModule.addListener(
      OrganicExternalScreenModuleEventsMap.ON_SCENES_POOL_CHANGED,
      listener,
    );
    return () => {
      OrganicExternalScreenModule.removeListener(
        OrganicExternalScreenModuleEventsMap.ON_SCENES_POOL_CHANGED,
        listener,
      );
    };
  }, []);

  return (
    <View style={styles.container}>
      <Text style={styles.label}>Number of scenes: {scenesPool.length}</Text>
      {scenesPool.length > 0 && (
        <>
          <Pressable
            onPress={() => {
              OrganicExternalScreenModule.showIfPossible(scenesPool[0]);
            }}
            style={({ pressed }) => [
              styles.button,
              pressed && styles.buttonPressed,
            ]}
          >
            <Text style={styles.buttonLabel}>Show</Text>
          </Pressable>
          <Pressable
            onPress={() => {
              OrganicExternalScreenModule.hideIfPossible(scenesPool[0]);
            }}
            style={({ pressed }) => [
              styles.button,
              pressed && styles.buttonPressed,
            ]}
          >
            <Text style={styles.buttonLabel}>Hide</Text>
          </Pressable>
        </>
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    gap: 10,
  },
  label: {
    color: 'white',
  },
  button: {
    backgroundColor: '#3a86ff',
    alignItems: 'center',
    justifyContent: 'center',
    padding: 10,
    borderRadius: 5,
  },
  buttonPressed: {
    backgroundColor: '#a2d2ff',
  },
  buttonLabel: {
    color: 'white',
  },
});
