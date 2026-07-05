import { LightningElement } from 'lwc';
const DELAY = 300;
export default class MoviesSearch extends LightningElement {

    selectedType = "";
    selectedSearch = "";
    selectedPageNumber = "1";
    loading = false;
    delayTimeout;
    searchResult = [];

    get options() {
        return [
            { label: 'None', value: "" },
            { label: "Movie", value: "movie" },
            { label: "Series", value: "series" },
            { label: "Episode", value: "episode" },
        ];
    }
    
    handleChange(event) {
        let{name, value} = event.target;
        this.loading = true;
        if(name === "type"){
            this.selectedType = value;
        }else if(name === "search"){
            this.selectedSearch = value;
        }else if(name === "pageno"){
            this.selectedPageNumber = value;
        }

        //Debouncing 
        clearTimeout(this.delayTimeout);
        this.delayTimeout = setTimeout(() => {
            this.searchMovie();
        },DELAY);
    }

    async searchMovie() {
        const url = 'http://www.omdbapi.com/?s='+this.selectedSearch+'&type='+this.selectedType+'&page='+this.selectedPageNumber+'&apikey=8ebc3d25';
        const res = await fetch(url);
        const data = await res.json();
        console.log("Movie search output", data);
        this.loading = false;
        if(data.Response === "True"){
            this.searchResult = data.Search;
        }
    }
    get movieSearchResult() {
        return this.searchResult.length > 0 ? true : false;
    }
}