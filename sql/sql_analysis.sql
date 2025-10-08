Select *
From PortfolioProject..CovidDeaths
Where continent is not null 
order by 3,4;

-- Select Data that we are going to be starting with

Select Location, date, total_cases, new_cases, total_deaths, population
From PortfolioProject..CovidDeaths
Where continent is not null 
order by 1,2;

-- Total Cases vs Total Deaths
-- Shows likelihood of dying if you contract covid in your country

Select Location, date, total_cases,total_deaths, (total_deaths/total_cases)*100 as DeathPercentage
From PortfolioProject..CovidDeaths
Where location like '%states%'
and continent is not null 
order by 1,2

-- Total Cases vs Population
-- Shows what percentage of population infected with Covid

Select Location, date, Population, total_cases,  (total_cases/population)*100 as PercentPopulationInfected
From PortfolioProject..CovidDeaths
--Where location like '%states%'
order by 1,2


-- Countries with Highest Infection Rate compared to Population

Select Location, Population, MAX(total_cases) as HighestInfectionCount,  Max((total_cases/population))*100 as PercentPopulationInfected
From PortfolioProject..CovidDeaths
--Where location like '%states%'
Group by Location, Population
order by PercentPopulationInfected desc

-- Countries with Highest Death Count per Population

Select Location, SUM(cast(Total_deaths as int)) as TotalDeathCount
From PortfolioProject..CovidDeaths
--Where location like '%states%'
Where continent is not null 
Group by Location
order by TotalDeathCount desc

-- BREAKING THINGS DOWN BY CONTINENT

-- Showing contintents with the highest death count per population

Select continent, SUM(cast(Total_deaths as int)) as TotalDeathCount
From PortfolioProject..CovidDeaths
--Where location like '%states%'
Where continent is not null 
Group by continent
order by TotalDeathCount desc

--looking at total population and vaccination with cte
WITH popvsvacc(continent,location,totpop,totvacc) as
(
Select d.continent,d.location,sum(d.population) as tot_pop,sum(cast(v.total_vaccinations as bigint)) as tot_vacc_persons 
from portfolioproject..CovidDeaths d
Join portfolioproject..CovidVaccinations v
ON d.location=v.location and d.date=v.date
where d.continent is not null
group by d.continent,d.location
)
Select *,(totvacc/totpop)*100 as vacc_percent  from popvsvacc
;

Drop Table IF EXISTS #percentpopvsvacc;
--temp table
Create Table #percentpopvsvacc(
Continent nvarchar(255),
Location nvarchar(255),
Population NUMERIC(18,2),
tot_vacc NUMERIC(18,2),
vaccperpop NUMERIC(18,6)
)
Insert INTO #percentpopvsvacc
Select d.continent,d.location,sum(d.population) as Population,sum(cast(v.total_vaccinations as bigint)) as tot_vacc,sum(cast(v.total_vaccinations as bigint))/sum(d.population) as vaccperpop
from portfolioproject..CovidDeaths d
Join portfolioproject..CovidVaccinations v
ON d.location=v.location and d.date=v.date
where d.continent is not null
group by d.continent,d.location; 

Select * from #percentpopvsvacc;

--creating a view
Create view vaccperpop as
Select d.continent,d.location,sum(d.population) as Population,sum(cast(v.total_vaccinations as bigint)) as tot_vacc,sum(cast(v.total_vaccinations as bigint))/sum(d.population) as vaccperpop
from portfolioproject..CovidDeaths d
Join portfolioproject..CovidVaccinations v
ON d.location=v.location and d.date=v.date
where d.continent is not null
group by d.continent,d.location
;
