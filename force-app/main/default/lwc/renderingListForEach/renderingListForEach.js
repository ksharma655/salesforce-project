import { LightningElement } from 'lwc';

export default class RenderingListForEach extends LightningElement {
    contacts = [
        {
            Id: 1,
            Name: 'Karan Sharma',
            Title: 'Founder'
        },
        {
            Id: 2,
            Name: 'Rakesh Sharma',
            Title: 'Manager'
        },
        {
            Id: 3,
            Name: 'Kanishk Sharma',
            Title: 'Gm'
        },
    ]
}