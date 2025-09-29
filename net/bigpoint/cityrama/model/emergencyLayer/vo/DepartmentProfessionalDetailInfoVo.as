package net.bigpoint.cityrama.model.emergencyLayer.vo
{
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalLevelDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ProfessionalTraitDTO;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.IProfessionalCharacteristicsVo;
   import net.bigpoint.cityrama.view.schoolBook.CharacteristicsEntryVo;
   import net.bigpoint.cityrama.view.schoolBook.ui.components.IProfessionalSlotVo;
   
   public class DepartmentProfessionalDetailInfoVo implements IProfessionalSlotVo, IProfessionalCharacteristicsVo
   {
      private var _name:String;
      
      private var _levelsConfig:Vector.<ConfigProfessionalLevelDTO>;
      
      private var _traits:Vector.<String>;
      
      private var _unspentSkillPoints:uint;
      
      private var _dismissIsUnlocked:Boolean;
      
      protected var _dto:ProfessionalDTO;
      
      private var _attributes:Vector.<ProfessionalAttributeVO>;
      
      public function DepartmentProfessionalDetailInfoVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      private static function sortAttributes(param1:ProfessionalAttributeVO, param2:ProfessionalAttributeVO) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            §§push(param1.configId);
            if(_loc4_)
            {
               §§push(param2.configId);
               if(_loc4_ || Boolean(param2))
               {
                  if(§§pop() > §§pop())
                  {
                     if(_loc4_)
                     {
                        §§push(1);
                        if(_loc4_)
                        {
                           return §§pop();
                        }
                        §§goto(addr77);
                     }
                  }
                  else
                  {
                     §§push(param1.configId);
                  }
                  §§goto(addr79);
               }
               §§goto(addr61);
            }
            addr61:
            if(§§pop() < §§pop())
            {
               if(_loc4_ || _loc3_)
               {
               }
               §§goto(addr79);
            }
            addr79:
            return 0;
            §§push(param2.configId);
         }
         §§push(-1);
         if(!(_loc3_ && _loc3_))
         {
            addr77:
            return §§pop();
         }
         §§goto(addr79);
      }
      
      public function get dismissIsUnlocked() : Boolean
      {
         return this._dismissIsUnlocked;
      }
      
      public function set dismissIsUnlocked(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._dismissIsUnlocked = param1;
         }
      }
      
      public function get unspentSkillPoints() : uint
      {
         return this._dto.unspentSkillPoints;
      }
      
      public function get traits() : Vector.<String>
      {
         return this._traits;
      }
      
      public function set traits(param1:Vector.<String>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._traits = param1;
         }
      }
      
      public function get levelsConfig() : Vector.<ConfigProfessionalLevelDTO>
      {
         return this._levelsConfig;
      }
      
      public function setLevelsConfig(param1:Dictionary) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigProfessionalLevelDTO = null;
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            this._levelsConfig = new Vector.<ConfigProfessionalLevelDTO>(0);
         }
         for each(_loc2_ in param1)
         {
            if(!_loc5_)
            {
               this._levelsConfig.push(_loc2_);
            }
         }
      }
      
      public function get maxLevel() : Number
      {
         return this._levelsConfig.length;
      }
      
      public function get attributes() : Vector.<ProfessionalAttributeVO>
      {
         return this._attributes;
      }
      
      public function get levelupReady() : Boolean
      {
         return this._dto.canLevelUp;
      }
      
      public function get currentLevel() : uint
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ConfigProfessionalLevelDTO = null;
         var _loc1_:uint = 0;
         var _loc3_:int = 0;
         for each(_loc2_ in this.levelsConfig)
         {
            if(_loc5_)
            {
               §§push(_loc2_.xpThreshold);
               if(_loc5_)
               {
                  if(§§pop() > this.currentXp)
                  {
                     continue;
                  }
                  if(_loc6_ && Boolean(_loc3_))
                  {
                     continue;
                  }
               }
               addr67:
               _loc1_ = §§pop() + 1;
               addr65:
               continue;
            }
            §§push(_loc1_);
            if(_loc5_)
            {
               §§goto(addr65);
            }
            §§goto(addr67);
         }
         return _loc1_;
      }
      
      public function get levelProgressScalar() : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(this.currentXp);
         if(_loc4_)
         {
            §§push(§§pop() - this.levelsConfig[this.currentLevel - 1].xpThreshold);
            if(_loc4_ || _loc1_)
            {
               §§push(§§pop());
            }
         }
         var _loc1_:* = §§pop();
         return Math.min(_loc1_ / (this.nextLevelXpThreshold - this.levelsConfig[this.currentLevel - 1].xpThreshold),1);
      }
      
      public function get profImage() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push("small_");
         if(_loc1_)
         {
            §§push(§§pop() + this._dto.gfxId);
         }
         return §§pop();
      }
      
      public function get profLib() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§goto(addr36);
         }
         §§push("male");
         if(_loc2_ || _loc3_)
         {
         }
         addr36:
         if(!this._dto.gender)
         {
            §§push("female");
         }
         var _loc1_:String = §§pop();
         §§push("gui_professionals_");
         if(!_loc3_)
         {
            §§push(§§pop() + _loc1_);
         }
         return §§pop();
      }
      
      public function get profId() : Number
      {
         return this._dto.id;
      }
      
      public function get operationsLeft() : uint
      {
         return this._dto.lifetime;
      }
      
      public function get specialisationGfxId() : int
      {
         return this._dto.configSpecialisation.gfxId;
      }
      
      public function get specialisationLocaId() : String
      {
         return this._dto.configSpecialisation.locaId;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._name = param1;
         }
      }
      
      public function get currentXp() : Number
      {
         return this._dto.experience;
      }
      
      public function get nextLevelXpThreshold() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(this.levelsConfig.length > this.currentLevel)
            {
               if(!_loc2_)
               {
                  return this.levelsConfig[this.currentLevel].xpThreshold;
               }
            }
         }
         return 0;
      }
      
      public function get lastLevelXpThreshold() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.currentLevel);
            if(!_loc2_)
            {
               §§goto(addr55);
            }
            addr55:
            §§push(§§pop() > 0);
            if(_loc1_ || _loc2_)
            {
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§pop();
                     if(_loc1_)
                     {
                        §§push(this.currentLevel);
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(_loc1_)
               {
               }
            }
            return 0;
            §§push(§§pop() < this.levelsConfig.length);
         }
         return this.levelsConfig[this.currentLevel - 1].xpThreshold;
      }
      
      public function set dto(param1:ProfessionalDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._dto = param1;
         }
      }
      
      public function get department() : String
      {
         return this._dto.configSpecialisation.department;
      }
      
      public function get profSpecialisationGfxId() : Number
      {
         return this.specialisationGfxId;
      }
      
      public function get profSpecialisationLocaId() : String
      {
         return this.specialisationLocaId;
      }
      
      public function get characteristicEntries() : Vector.<CharacteristicsEntryVo>
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc2_:ProfessionalTraitDTO = null;
         var _loc3_:* = false;
         var _loc4_:CharacteristicsEntryVo = null;
         var _loc5_:String = null;
         var _loc1_:Vector.<CharacteristicsEntryVo> = new Vector.<CharacteristicsEntryVo>(0);
         for each(_loc2_ in this._dto.traits)
         {
            if(_loc10_ || Boolean(_loc2_))
            {
               §§push(false);
               if(!(_loc11_ && Boolean(this)))
               {
                  _loc3_ = §§pop();
                  if(_loc10_)
                  {
                     §§push(0);
                     if(!(_loc11_ && Boolean(_loc2_)))
                     {
                        var _loc8_:* = §§pop();
                        if(_loc10_ || _loc3_)
                        {
                           for each(_loc4_ in _loc1_)
                           {
                              if(_loc4_.localeId == _loc2_.config.localeid)
                              {
                                 if(!(_loc11_ && Boolean(_loc1_)))
                                 {
                                    §§push(_loc4_);
                                    §§push(_loc4_.amountSum);
                                    if(_loc10_ || Boolean(this))
                                    {
                                       §§push(_loc2_.config.value);
                                       if(_loc10_)
                                       {
                                          §§push(§§pop() * _loc2_.stacks);
                                       }
                                       §§push(§§pop() + §§pop());
                                    }
                                    §§pop().amountSum = §§pop();
                                    if(_loc11_ && Boolean(_loc1_))
                                    {
                                       continue;
                                    }
                                 }
                                 _loc3_ = true;
                              }
                           }
                        }
                        addr155:
                        if(!_loc11_)
                        {
                           §§push(_loc3_);
                        }
                        §§push("male");
                        if(_loc10_)
                        {
                        }
                        _loc5_ = §§pop();
                        if(_loc10_)
                        {
                           addr171:
                           _loc1_.push(new CharacteristicsEntryVo(_loc2_.config.localeid,_loc2_.config.value * _loc2_.stacks,_loc5_));
                        }
                        continue;
                     }
                     addr152:
                     if(§§pop())
                     {
                        if(!_loc10_)
                        {
                           continue;
                        }
                        §§goto(addr155);
                     }
                     else
                     {
                        §§push("female");
                     }
                     §§goto(addr155);
                  }
               }
               if(§§pop())
               {
                  continue;
               }
               if(_loc10_)
               {
               }
               §§goto(addr171);
            }
            §§goto(addr152);
            §§push(this._dto.gender);
         }
         return _loc1_;
      }
      
      public function set attributes(param1:Vector.<ProfessionalAttributeVO>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._attributes = param1;
            if(_loc2_)
            {
            }
            §§goto(addr30);
         }
         this._attributes.sort(sortAttributes);
         addr30:
      }
   }
}

