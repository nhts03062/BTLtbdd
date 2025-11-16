import React, { useState, useEffect } from 'react';
import { View, Text, TouchableOpacity, StyleSheet, TextInput, Linking, Platform } from 'react-native';
import * as Location from 'expo-location';

// Only import react-native-maps on native platforms
let MapView = null;
let Marker = null;

if (Platform.OS !== 'web') {
  try {
    const Maps = require('react-native-maps');
    MapView = Maps.default || Maps;
    Marker = Maps.Marker;
  } catch (e) {
    console.warn('react-native-maps is not available');
  }
}

const SelectLocation = ({ navigation, route }) => {
  const [location, setLocation] = useState({
    latitude: 10.8231,  // Default to Ho Chi Minh City
    longitude: 106.6297,
  });
  const [address, setAddress] = useState('');
  const [locationType, setLocationType] = useState('Home');

  // Hàm mở bản đồ trên trình duyệt
  const openMapInBrowser = (latitude, longitude) => {
    const url = `https://www.google.com/maps?q=${latitude},${longitude}`;
    Linking.openURL(url).catch((err) => console.error('An error occurred', err));
  };

  // Hàm xử lý khi người dùng xác nhận chọn địa chỉ
  const handleConfirm = () => {
    // Cập nhật địa chỉ trong OrderReview và quay lại màn hình đó
    navigation.navigate('NewAddress', { selectedAddress: address });
  };

  // Lấy quyền truy cập vị trí và vị trí hiện tại của người dùng
  useEffect(() => {
    (async () => {
      let { status } = await Location.requestForegroundPermissionsAsync();
      if (status !== 'granted') {
        alert('Permission to access location was denied');
        return;
      }

      let currentLocation = await Location.getCurrentPositionAsync({});
      const latitude = currentLocation.coords.latitude;
      const longitude = currentLocation.coords.longitude;

      setLocation({
        latitude: latitude,
        longitude: longitude,
      });

      // Sử dụng Expo Location API thay vì Google Geocoding để tránh lỗi billing
      try {
        const addressResponse = await Location.reverseGeocodeAsync({
          latitude: latitude,
          longitude: longitude,
        });

        if (addressResponse && addressResponse.length > 0) {
          const addr = addressResponse[0];
          const formattedAddress = `${addr.street || ''} ${addr.name || ''}, ${addr.district || ''}, ${addr.city || ''}, ${addr.region || ''}`.trim();
          setAddress(formattedAddress || `${latitude.toFixed(6)}, ${longitude.toFixed(6)}`);
        } else {
          setAddress(`${latitude.toFixed(6)}, ${longitude.toFixed(6)}`);
        }
      } catch (error) {
        console.error('Error getting address:', error);
        setAddress(`${latitude.toFixed(6)}, ${longitude.toFixed(6)}`);
      }
    })();
  }, []);

  return (
    <View style={styles.container}>
      {location && Platform.OS !== 'web' && MapView ? (
        <MapView
          style={styles.map}
          initialRegion={{
            latitude: location.latitude,
            longitude: location.longitude,
            latitudeDelta: 0.015,
            longitudeDelta: 0.0121,
          }}
          onRegionChangeComplete={async (region) => {
            setLocation(region);
            // Sử dụng Expo Location API thay vì Google Geocoding
            try {
              const addressResponse = await Location.reverseGeocodeAsync({
                latitude: region.latitude,
                longitude: region.longitude,
              });

              if (addressResponse && addressResponse.length > 0) {
                const addr = addressResponse[0];
                const formattedAddress = `${addr.street || ''} ${addr.name || ''}, ${addr.district || ''}, ${addr.city || ''}, ${addr.region || ''}`.trim();
                setAddress(formattedAddress || `${region.latitude.toFixed(6)}, ${region.longitude.toFixed(6)}`);
              } else {
                setAddress(`${region.latitude.toFixed(6)}, ${region.longitude.toFixed(6)}`);
              }
            } catch (error) {
              console.error('Error getting address:', error);
              setAddress(`${region.latitude.toFixed(6)}, ${region.longitude.toFixed(6)}`);
            }
          }}
        >
          {Marker ? <Marker coordinate={location} /> : null}
        </MapView>
      ) : null}

      {/* Web fallback: show a simple view and a button to open Google Maps in browser */}
      {location && Platform.OS === 'web' && (
        <View style={{ height: 300, justifyContent: 'center', alignItems: 'center' }}>
          <Text style={{ marginBottom: 8 }}>Map preview is not available on web.</Text>
          <TouchableOpacity onPress={() => openMapInBrowser(location.latitude, location.longitude)}>
            <Text style={{ color: 'blue' }}>Open Map in Browser</Text>
          </TouchableOpacity>
        </View>
      )}
      <View style={styles.bottomContainer}>
        <Text style={styles.label}>Select location</Text>
        <TextInput
          style={styles.addressInput}
          value={address}
          onChangeText={setAddress}
          placeholder="Enter or select address"
        />
        {location && (
          <TouchableOpacity onPress={() => openMapInBrowser(location.latitude, location.longitude)}>
            <Text style={{ color: 'blue', marginBottom: 15 }}>Open Map in Chrome</Text>
          </TouchableOpacity>
        )}
        <View style={styles.radioContainer}>
          <TouchableOpacity onPress={() => setLocationType('Home')}>
            <Text style={locationType === 'Home' ? styles.radioSelected : styles.radio}>Home</Text>
          </TouchableOpacity>
          <TouchableOpacity onPress={() => setLocationType('Work')}>
            <Text style={locationType === 'Work' ? styles.radioSelected : styles.radio}>Work</Text>
          </TouchableOpacity>
          <TouchableOpacity onPress={() => setLocationType('Other')}>
            <Text style={locationType === 'Other' ? styles.radioSelected : styles.radio}>Other</Text>
          </TouchableOpacity>
        </View>
        <TouchableOpacity style={styles.confirmButton} onPress={handleConfirm}>
          <Text style={styles.confirmButtonText}>Confirm</Text>
        </TouchableOpacity>
      </View>
    </View>
  );
};

const styles = StyleSheet.create({
  container: { flex: 1 },
  map: { flex: 1 },
  bottomContainer: {
    backgroundColor: '#fff',
    padding: 20,
    borderTopLeftRadius: 20,
    borderTopRightRadius: 20,
  },
  label: { fontSize: 16, fontWeight: 'bold', marginBottom: 10 },
  addressInput: {
    borderColor: '#ddd',
    borderWidth: 1,
    borderRadius: 10,
    padding: 10,
    marginBottom: 15,
  },
  radioContainer: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    marginBottom: 15,
  },
  radio: { fontSize: 16, color: '#888' },
  radioSelected: { fontSize: 16, color: '#007AFF' },
  confirmButton: {
    backgroundColor: '#007AFF',
    borderRadius: 10,
    paddingVertical: 15,
    alignItems: 'center',
  },
  confirmButtonText: { color: '#fff', fontSize: 16, fontWeight: 'bold' },
});

export default SelectLocation;
