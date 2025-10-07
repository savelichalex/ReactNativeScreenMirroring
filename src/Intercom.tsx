import Intercom from '@intercom/intercom-react-native';
import { useEffect, useState } from 'react';

export function IntercomTest() {
  const [intercom] = useState(Intercom);

  useEffect(() => {
    async function setupIntercom() {
      /**
       * Not really matter for the issue,
       * this is to emulate normal behaviour of the SDK
       */
      await Intercom.loginUserWithUserAttributes({
        userId: '<USER_ID>',
      });
      await Intercom.updateUser({
        userId: '<USER_ID>',
        languageOverride: 'en',
        customAttributes: {},
      });
    }

    setupIntercom();
  }, [intercom]);

  return null;
}
