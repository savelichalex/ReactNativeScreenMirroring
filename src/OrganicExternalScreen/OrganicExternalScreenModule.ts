import { NativeModule, requireNativeModule } from 'expo';

import { OrganicExternalScreenModuleEvents } from './OrganicExternalScreenModule.types';

declare class OrganicExternalScreenModule extends NativeModule<OrganicExternalScreenModuleEvents> {
  showIfPossible: (sceneId: string) => void;
  hideIfPossible: (sceneId: string) => void;
  scenesPool: string[];
}

// This call loads the native module object from the JSI.
export default requireNativeModule<OrganicExternalScreenModule>(
  'OrganicExternalScreen',
);
