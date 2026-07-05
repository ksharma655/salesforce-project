import { LightningElement, track } from 'lwc';

export default class QuoteDesignDetailsTab extends LightningElement {
    @track moduleType = '415W M415-BLK-H-AC';
    @track storageOptions = [
        { label: 'SunVault 13', value: 'SunVault 13' },
        { label: 'SunVault 10', value: 'SunVault 10' },
    ];
    @track evChargerOptions = [
        { label: 'None', value: 'None' },
        { label: 'Tesla Charger', value: 'Tesla Charger' },
    ];
    @track monitoringOptions = [
        { label: 'PV56 Monitoring Kit', value: 'PV56 Monitoring Kit' },
    ];
    @track mountingOptions = [
        { label: 'Invisimount', value: 'Invisimount' },
    ];
    @track evOutletOptions = [
        { label: 'None', value: 'None' },
        { label: 'Standard', value: 'Standard' },
    ];

    @track roofs = [
        {
            id: '001',
            name: 'Roof 1',
            pitch: '0°',
            azimuth: '0°',
            moduleCount: '12',
            annualSolarAccess: '84%',
        },
    ];

    @track roofColumns = [
        { label: 'Name', fieldName: 'name', type: 'text' },
        { label: 'Pitch', fieldName: 'pitch', type: 'text' },
        { label: 'Azimuth', fieldName: 'azimuth', type: 'text' },
        { label: 'Module Count', fieldName: 'moduleCount', type: 'number' },
        { label: 'Annual Solar Access', fieldName: 'annualSolarAccess', type: 'text' },
    ];
    @track roofs = []; // Table data
    @track showModal = false; // Modal visibility
    @track newRoof = {
        pitch: '',
        azimuth: '',
        moduleCount: 0,
        solarAccess: {},
    };

    @track solarAccessData = []; // Dynamic data for months

    months = ['JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN', 'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'];

    roofColumns = [
        { label: 'Name', fieldName: 'name' },
        { label: 'Pitch', fieldName: 'pitch' },
        { label: 'Azimuth', fieldName: 'azimuth' },
        { label: 'Module Count', fieldName: 'moduleCount' },
        { label: 'Annual Solar Access', fieldName: 'annualSolarAccess', type: 'percent' },
    ];
    connectedCallback() {
        // Initialize solar access data for each month with 0
        this.solarAccessData = this.months.map((month) => ({
            month: month,
            value: 0,
        }));
    }

    handleNewRoofClick() {
        this.showModal = true;
    }

    closeModal() {
        this.showModal = false;
    }

    handleInputChange(event) {
        const { name, value } = event.target;
        this.newRoof[name] = value;
    }

    handleSolarAccessChange(event) {
        const month = event.target.dataset.month;
        const value = Number(event.target.value);

        // Update the corresponding month's solar access value
        this.solarAccessData = this.solarAccessData.map((item) =>
            item.month === month ? { ...item, value } : item
        );

        // Reflect changes in the newRoof.solarAccess object
        this.newRoof.solarAccess[month] = value;
    }

    saveNewRoof() {
        // Calculate annual solar access
        const totalAccess = Object.values(this.newRoof.solarAccess).reduce((sum, val) => sum + val, 0) / 12;

        // Add new roof record to the table
        this.roofs = [
            ...this.roofs,
            {
                id: this.roofs.length + 1,
                name: `Roof ${this.roofs.length + 1}`,
                pitch: this.newRoof.pitch,
                azimuth: this.newRoof.azimuth,
                moduleCount: this.newRoof.moduleCount,
                annualSolarAccess: totalAccess,
            },
        ];

        // Reset form and close modal
        this.resetNewRoof();
        this.closeModal();
    }

    resetNewRoof() {
        this.newRoof = {
            pitch: '',
            azimuth: '',
            moduleCount: 0,
            solarAccess: {},
        };

        // Reset solar access data
        this.solarAccessData = this.months.map((month) => ({
            month: month,
            value: 0,
        }));
    }
}