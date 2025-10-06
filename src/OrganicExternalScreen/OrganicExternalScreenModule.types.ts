export enum OrganicExternalScreenModuleEventsMap {
  ON_SCENES_POOL_CHANGED = 'OrganicExternalScreen_scenesPoolChanged',
}

export type OrganicExternalScreenModuleEvents = {
  [OrganicExternalScreenModuleEventsMap.ON_SCENES_POOL_CHANGED]: () => void;
};
