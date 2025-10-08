/**
 * @format
 */

import { AppRegistry } from 'react-native';
import App from './App';
import { ExternalScreen } from './src/ExternalScreen'
import { name as appName } from './app.json';

AppRegistry.registerComponent(appName, () => App);
AppRegistry.registerComponent("ExternalScreen", () => ExternalScreen)