package net.bigpoint.cityrama.model.menu.vo
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.UserLevelProxy;
   import net.bigpoint.util.LocaUtils;
   
   public class HUDVo
   {
      private var _virtualCurrency:Number;
      
      private var _realCurrency:Number;
      
      private var _level:Number;
      
      private var _happiness:Number;
      
      private var _energy:Number;
      
      private var _energyModifier:Number;
      
      private var _happinessModifier:Number;
      
      private var _population:Vector.<PopulationTypeVo>;
      
      private var _specialCurrencies:Vector.<SpecialCurrencyVo>;
      
      private var _xp:Number;
      
      private var _xpCap:Number;
      
      private var _xpNextSubLevelCap:Number;
      
      private var _xpLastSubLevelCap:Number;
      
      private var _maxPopulation:Number;
      
      private var _producedEnergy:Number;
      
      private var _usedEnergy:Number;
      
      private var _producedHappiness:Number;
      
      private var _usedHappiness:Number;
      
      public function HUDVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      public function get virtualCurrency() : Number
      {
         return this._virtualCurrency;
      }
      
      public function set virtualCurrency(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._virtualCurrency = param1;
         }
      }
      
      public function get realCurrency() : Number
      {
         return this._realCurrency;
      }
      
      public function set realCurrency(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._realCurrency = param1;
         }
      }
      
      public function get level() : Number
      {
         return this._level;
      }
      
      public function set level(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._level = param1;
         }
      }
      
      public function get happiness() : Number
      {
         return this._happiness;
      }
      
      public function set happiness(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._happiness = param1;
         }
      }
      
      public function get energy() : Number
      {
         return this._energy;
      }
      
      public function set energy(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._energy = param1;
         }
      }
      
      public function get population() : Vector.<PopulationTypeVo>
      {
         return this._population;
      }
      
      public function set population(param1:Vector.<PopulationTypeVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._population = param1;
         }
      }
      
      public function get xpCap() : Number
      {
         return this._xpCap;
      }
      
      public function set xpCap(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._xpCap = param1;
         }
      }
      
      public function get xp() : Number
      {
         return this._xp;
      }
      
      public function set xp(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._xp = param1;
         }
      }
      
      public function get specialCurrencies() : Vector.<SpecialCurrencyVo>
      {
         return this._specialCurrencies;
      }
      
      public function set specialCurrencies(param1:Vector.<SpecialCurrencyVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._specialCurrencies = param1;
         }
      }
      
      public function get maxPopulation() : Number
      {
         return this._maxPopulation;
      }
      
      public function set maxPopulation(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._maxPopulation = param1;
         }
      }
      
      public function get energyModifier() : Number
      {
         return this._energyModifier;
      }
      
      public function set energyModifier(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._energyModifier = param1;
         }
      }
      
      public function get happinessModifier() : Number
      {
         return this._happinessModifier;
      }
      
      public function set happinessModifier(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._happinessModifier = param1;
         }
      }
      
      public function get producedEnergy() : Number
      {
         return this._producedEnergy;
      }
      
      public function set producedEnergy(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._producedEnergy = param1;
         }
      }
      
      public function get usedEnergy() : Number
      {
         return this._usedEnergy;
      }
      
      public function set usedEnergy(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._usedEnergy = param1;
         }
      }
      
      public function get producedHappiness() : Number
      {
         return this._producedHappiness;
      }
      
      public function set producedHappiness(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._producedHappiness = param1;
         }
      }
      
      public function get usedHappiness() : Number
      {
         return this._usedHappiness;
      }
      
      public function set usedHappiness(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._usedHappiness = param1;
         }
      }
      
      public function get xpNextSubLevelCap() : Number
      {
         return this._xpNextSubLevelCap;
      }
      
      public function set xpNextSubLevelCap(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._xpNextSubLevelCap = param1;
         }
      }
      
      public function get xpToNextFullLevel() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this.xpCap);
         if(_loc1_)
         {
            §§push(this._xpLastSubLevelCap);
            if(_loc1_ || _loc1_)
            {
               §§push(§§pop() - §§pop());
               if(!_loc2_)
               {
                  §§push(this.xp);
               }
            }
            §§push(§§pop() - §§pop());
         }
         return §§pop();
      }
      
      public function get xpToNextSubLevel() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this.xpNextSubLevelCap);
         if(!_loc1_)
         {
            §§push(this._xpLastSubLevelCap);
            if(_loc2_ || _loc2_)
            {
               §§push(§§pop() - §§pop());
               if(_loc2_)
               {
                  §§push(this.xp);
               }
            }
            §§push(§§pop() - §§pop());
         }
         return §§pop();
      }
      
      public function get levelProgress() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this.xp);
         if(!_loc2_)
         {
            §§push(this._xpLastSubLevelCap);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop() + §§pop());
               if(_loc1_ || _loc1_)
               {
                  §§push(this.xpCap);
               }
            }
            §§push(§§pop() / §§pop());
         }
         return §§pop();
      }
      
      public function get populationData() : ArrayCollection
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:PopulationTypeVo = null;
         var _loc1_:ArrayCollection = new ArrayCollection();
         for each(_loc2_ in this.population)
         {
            if(_loc6_)
            {
               _loc1_.addItem(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function get specialCurrencyData() : ArrayCollection
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:SpecialCurrencyVo = null;
         var _loc1_:ArrayCollection = new ArrayCollection();
         for each(_loc2_ in this.specialCurrencies)
         {
            if(!_loc5_)
            {
               _loc1_.addItem(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function get showMultipleCurrencyResources() : Boolean
      {
         return this.specialCurrencies.length > 1;
      }
      
      public function get populationTooltip() : String
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:PopulationTypeVo = null;
         var _loc1_:* = "0";
         var _loc3_:int = 0;
         for each(_loc2_ in this.population)
         {
            if(_loc6_)
            {
               §§push(_loc2_.type);
               if(!_loc5_)
               {
                  §§push(ServerResConst.RESOURCE_WORKERS);
                  if(!_loc5_)
                  {
                     §§push(§§pop() == §§pop());
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        if(§§pop())
                        {
                           if(!_loc5_)
                           {
                              §§pop();
                              addr123:
                              if(!_loc5_)
                              {
                                 §§push(this.population.length == 1);
                              }
                              §§push(_loc2_.amountString);
                              if(_loc5_)
                              {
                              }
                              _loc1_ = §§pop();
                              continue;
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc5_ && Boolean(_loc3_))
                        {
                           continue;
                        }
                     }
                     addr102:
                     §§push(_loc2_.type);
                     if(_loc6_ || Boolean(this))
                     {
                        addr118:
                        §§push(ServerResConst.RESOURCE_POPULATION);
                     }
                  }
                  if(§§pop() != §§pop())
                  {
                     continue;
                  }
                  if(_loc5_)
                  {
                     continue;
                  }
               }
               §§goto(addr123);
               §§push(§§pop());
            }
            §§push(_loc2_.amountString);
            if(_loc6_ || Boolean(_loc1_))
            {
               §§push(§§pop());
               if(_loc6_ || Boolean(this))
               {
               }
               §§goto(addr118);
            }
            _loc1_ = §§pop();
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               §§goto(addr102);
            }
            §§goto(addr123);
         }
         return LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.popBar",[_loc1_,this.maxPopulation]);
      }
      
      public function get energyBarTooltip() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this.energy);
            if(_loc2_ || _loc1_)
            {
               §§push(0.25);
               if(!(_loc1_ && _loc1_))
               {
                  if(§§pop() < §§pop())
                  {
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(LocaUtils);
                        §§push("rcl.tooltips.hud");
                        §§push("rcl.tooltips.hud.energyLow");
                        §§push(this.producedEnergy);
                        §§push(this.usedEnergy);
                        §§push(this.energyModifier);
                        if(_loc2_)
                        {
                           §§push(§§pop() * 100);
                        }
                        §§push(§§pop().getString(§§pop(),§§pop(),null));
                        if(_loc2_)
                        {
                           return §§pop();
                        }
                     }
                     else
                     {
                        addr199:
                        §§push(LocaUtils);
                        §§push("rcl.tooltips.hud");
                        §§push("rcl.tooltips.hud.energyHigh");
                        §§push(this.producedEnergy);
                        §§push(this.usedEnergy);
                        §§push(this.energyModifier);
                        if(_loc2_)
                        {
                           §§push(§§pop() * 100);
                        }
                        §§push(§§pop().getString(§§pop(),§§pop(),null));
                        if(_loc2_)
                        {
                           return §§pop();
                        }
                     }
                  }
                  else
                  {
                     §§push(this.energy);
                     if(_loc1_)
                     {
                     }
                     addr99:
                     §§push(0.5);
                     if(_loc2_ || _loc2_)
                     {
                        addr191:
                        §§push(§§pop() < §§pop());
                        if(_loc2_ || _loc2_)
                        {
                           addr122:
                           if(§§pop())
                           {
                              if(_loc2_ || Boolean(this))
                              {
                                 addr130:
                                 §§push(LocaUtils);
                                 §§push("rcl.tooltips.hud");
                                 §§push("rcl.tooltips.hud.energyMedium");
                                 §§push(this.producedEnergy);
                                 §§push(this.usedEnergy);
                                 §§push(this.energyModifier);
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§push(§§pop() * 100);
                                 }
                                 §§push(§§pop().getString(§§pop(),§§pop(),null));
                                 if(!_loc1_)
                                 {
                                    return §§pop();
                                 }
                              }
                           }
                           §§push(this.energy);
                           if(!(_loc1_ && _loc1_))
                           {
                              addr164:
                              §§push(0.5);
                              if(!_loc1_)
                              {
                                 §§push(§§pop() >= §§pop());
                                 if(_loc2_ || _loc2_)
                                 {
                                    addr176:
                                    if(§§pop())
                                    {
                                       if(_loc2_ || Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 §§pop();
                                 addr224:
                                 if(!_loc1_)
                                 {
                                    §§push(this.energy);
                                 }
                                 §§push(LocaUtils);
                                 §§push("rcl.tooltips.hud");
                                 §§push("rcl.tooltips.hud.energyVeryHigh");
                                 §§push(this.producedEnergy);
                                 §§push(this.usedEnergy);
                                 §§push(this.energyModifier);
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    §§push(§§pop() * 100);
                                 }
                                 §§push(§§pop().getString(§§pop(),§§pop(),null));
                              }
                           }
                           §§push(0.75);
                        }
                        if(§§pop())
                        {
                           if(!(_loc1_ && _loc2_))
                           {
                              §§goto(addr199);
                           }
                        }
                        §§goto(addr224);
                     }
                  }
                  return §§pop();
               }
               §§goto(addr191);
               §§push(§§pop() < §§pop());
            }
            §§push(0.25);
            if(!_loc1_)
            {
               §§push(§§pop() >= §§pop());
               if(!(_loc1_ && _loc1_))
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr122);
                  }
                  §§goto(addr176);
               }
               §§pop();
               if(_loc2_)
               {
               }
               §§goto(addr130);
            }
            §§goto(addr191);
         }
         §§push(this.energy);
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr99);
         }
         §§goto(addr164);
      }
      
      public function get happinessBarTooltip() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.happiness);
            if(_loc1_ || _loc2_)
            {
               §§push(0.25);
               if(_loc1_)
               {
                  if(§§pop() < §§pop())
                  {
                     if(_loc1_ || _loc2_)
                     {
                        §§push(LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.moodLow",[this.producedHappiness,this.usedHappiness,25]));
                        if(!(_loc2_ && Boolean(this)))
                        {
                           return §§pop();
                        }
                     }
                  }
                  else
                  {
                     §§push(this.happiness);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(0.25);
                        if(_loc1_)
                        {
                        }
                        addr170:
                        §§push(§§pop() >= §§pop());
                        if(_loc1_ || _loc1_)
                        {
                           addr160:
                           if(§§pop())
                           {
                              if(_loc1_)
                              {
                                 addr163:
                                 §§pop();
                                 addr198:
                                 if(_loc1_)
                                 {
                                    §§push(this.happiness);
                                 }
                                 §§push(LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.moodVeryHigh",[this.producedHappiness,this.usedHappiness,100]));
                              }
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc1_)
                           {
                           }
                        }
                        §§goto(addr198);
                     }
                     addr110:
                     §§push(0.5);
                     if(_loc1_ || Boolean(this))
                     {
                        §§push(§§pop() < §§pop());
                        if(!_loc2_)
                        {
                           addr121:
                           if(§§pop())
                           {
                              if(_loc1_)
                              {
                                 §§push(LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.moodMedium",[this.producedHappiness,this.usedHappiness,50]));
                                 if(_loc1_)
                                 {
                                    return §§pop();
                                 }
                              }
                           }
                           addr139:
                           §§push(this.happiness);
                           if(!(_loc2_ && _loc1_))
                           {
                              addr148:
                              §§push(0.5);
                              if(_loc2_)
                              {
                              }
                              §§push(§§pop() < §§pop());
                           }
                        }
                     }
                     §§goto(addr170);
                  }
                  §§goto(addr208);
               }
               §§push(§§pop() >= §§pop());
               if(_loc1_ || _loc1_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(!(_loc2_ && _loc1_))
                        {
                           §§pop();
                           if(_loc1_)
                           {
                              §§push(this.happiness);
                              if(_loc1_ || Boolean(this))
                              {
                                 §§goto(addr110);
                              }
                              §§goto(addr148);
                           }
                           §§goto(addr139);
                        }
                        §§goto(addr163);
                     }
                     §§goto(addr121);
                  }
               }
               §§goto(addr160);
            }
            §§goto(addr148);
            §§push(0.75);
         }
         §§push(LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.moodHigh",[this.producedHappiness,this.usedHappiness,75]));
         if(!(_loc2_ && _loc1_))
         {
            return §§pop();
         }
         addr208:
         return §§pop();
      }
      
      public function get levelBarTooltip() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this.xpToNextFullLevel);
            if(!_loc2_)
            {
               §§push(0);
               if(!(_loc2_ && _loc1_))
               {
                  if(§§pop() <= §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.xpBar.maxReached"));
                        if(!_loc2_)
                        {
                           return §§pop();
                        }
                     }
                     else
                     {
                        addr68:
                        §§push(LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.xpBar",[this.xpToNextFullLevel]));
                        if(!(_loc2_ && _loc1_))
                        {
                           return §§pop();
                        }
                     }
                  }
                  else
                  {
                     §§push(this.xpNextSubLevelCap);
                  }
                  §§goto(addr99);
               }
               addr60:
               if(§§pop() == §§pop())
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     §§goto(addr68);
                  }
                  §§goto(addr99);
               }
            }
            §§goto(addr60);
            §§push(UserLevelProxy.NO_NEXT_SUBLEVEL);
         }
         addr99:
         LocaUtils.getString("rcl.tooltips.hud","rcl.tooltips.hud.xpBar.sublevel",[this.xpToNextSubLevel,this.xpToNextFullLevel]);
         return §§pop();
      }
      
      public function get xpLastSubLevelCap() : Number
      {
         return this._xpLastSubLevelCap;
      }
      
      public function set xpLastSubLevelCap(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._xpLastSubLevelCap = param1;
         }
      }
   }
}

