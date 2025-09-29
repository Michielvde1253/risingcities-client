package net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigSecurityGradeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MasteryChallengeDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   
   public class SpecificPlayfieldItemUiInfolayerContentVo extends PlayfieldItemUiInfolayerContentVo
   {
      private var _modifiedValues:SpecificPlayfieldItemModifiedValueVo;
      
      private var _emergencyFeatureDisabled:Boolean;
      
      private var _emergencyRunning:Boolean;
      
      public function SpecificPlayfieldItemUiInfolayerContentVo(param1:uint, param2:Point, param3:ConfigPlayfieldItemDTO, param4:MasteryChallengeDTO = null, param5:String = "", param6:Number = 0, param7:SpecificPlayfieldItemModifiedValueVo = null)
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         if(_loc8_)
         {
            super(param1,param2,param3,param4,param5,param6);
            if(!_loc9_)
            {
               this._modifiedValues = param7;
            }
         }
      }
      
      public function set emergencyFeatureDisabled(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._emergencyFeatureDisabled = param1;
         }
      }
      
      public function set emergencyRunning(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._emergencyRunning = param1;
         }
      }
      
      public function get baseharvestOutput() : ConfigOutputDTO
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this._modifiedValues);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     §§push(this._modifiedValues);
                  }
               }
            }
            return §§pop().modBaseHarvestOutput;
         }
         return super.infoLayerConfigPlayfieldItemVo.baseharvestOutput;
      }
      
      public function get timerCycle() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._modifiedValues);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     §§push(this._modifiedValues);
                  }
               }
            }
            return §§pop().modTimerCycle;
         }
         return super.infoLayerConfigPlayfieldItemVo.timerCycle;
      }
      
      override public function get isReward() : Boolean
      {
         return true;
      }
      
      public function get moodValue() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._modifiedValues);
            if(!_loc1_)
            {
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     §§push(this._modifiedValues);
                  }
               }
            }
            return §§pop().modMoodValue;
         }
         return super.infoLayerConfigPlayfieldItemVo.moodValue;
      }
      
      public function get energyValue() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._modifiedValues);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§push(this._modifiedValues);
                  }
               }
            }
            return §§pop().modEnergyValue;
         }
         return super.infoLayerConfigPlayfieldItemVo.energyValue;
      }
      
      override public function get headerIconDynaVo() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.setHeaderIconType();
         }
         return super.headerIconDynaVo;
      }
      
      override public function get configSecurityGrades() : Vector.<ConfigSecurityGradeDTO>
      {
         return new Vector.<ConfigSecurityGradeDTO>();
      }
      
      override public function get specialText() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.isEmergencyItem);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop());
               if(_loc1_)
               {
                  addr113:
                  §§push(§§pop());
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(this._emergencyRunning);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                                 if(_loc1_)
                                 {
                                 }
                              }
                           }
                        }
                        addr94:
                        §§push(§§pop());
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                     addr112:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc1_))
                     {
                        addr121:
                        §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.emergencyDevice.deactivated"));
                        if(_loc1_)
                        {
                           §§goto(addr127);
                        }
                     }
                     §§goto(addr130);
                  }
                  addr130:
                  return §§pop();
                  §§push(super.specialText);
               }
               §§pop();
               if(_loc1_)
               {
                  §§push(this._emergencyFeatureDisabled);
                  if(!_loc2_)
                  {
                     §§goto(addr112);
                  }
                  §§goto(addr113);
               }
               §§goto(addr121);
            }
            if(§§pop())
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(LocaUtils.getString("rcl.guiinfolayer.inventory","rcl.guiinfolayer.inventory.text.emergencyDevice.blocked"));
                  if(!_loc2_)
                  {
                     return §§pop();
                  }
               }
               addr127:
               return §§pop();
            }
         }
         §§push(this.isEmergencyItem);
         if(_loc1_ || Boolean(this))
         {
            §§push(§§pop());
            if(_loc1_ || _loc1_)
            {
               §§goto(addr94);
            }
            §§goto(addr113);
         }
         §§goto(addr112);
      }
      
      public function get isHarvestReady() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._modifiedValues);
            if(!(_loc1_ && Boolean(this)))
            {
               if(§§pop())
               {
                  §§goto(addr52);
               }
            }
            §§push(§§pop().harvestReady);
            if(_loc2_)
            {
               return §§pop();
            }
            §§goto(addr52);
         }
         addr52:
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._modifiedValues);
         }
         false;
         return §§pop();
      }
      
      private function get isEmergencyItem() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:* = _data.tags;
         while(true)
         {
            if(!(§§hasnext(_loc3_,_loc2_)))
            {
               return false;
            }
         }
         return §§pop();
      }
      
      private function setHeaderIconType() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.isEmergencyItem);
            if(_loc1_ || Boolean(this))
            {
               §§push(§§pop());
               if(_loc1_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && _loc1_))
                  {
                     addr99:
                     if(§§pop())
                     {
                        if(_loc1_ || Boolean(this))
                        {
                           §§pop();
                           if(_loc1_ || Boolean(this))
                           {
                              §§push(this._emergencyFeatureDisabled);
                              if(_loc1_ || _loc1_)
                              {
                                 §§push(§§pop());
                                 if(_loc2_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr132);
                        }
                        §§push(§§pop());
                     }
                     if(§§pop())
                     {
                        if(!(_loc2_ && Boolean(this)))
                        {
                           headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_ALERT;
                           if(!_loc2_)
                           {
                              return;
                           }
                        }
                     }
                  }
                  if(!§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§pop();
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(this._emergencyRunning);
                           if(_loc2_ && _loc1_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr99);
               }
               §§push(§§pop());
               if(_loc1_ || Boolean(this))
               {
                  §§goto(addr99);
               }
            }
            §§goto(addr125);
         }
         addr125:
         if(§§pop())
         {
            if(!_loc2_)
            {
               headerIconType = AbstractUIInfolayerContentVo.HEADER_ICON_ALERT;
            }
         }
         addr132:
         this.isHarvestReady;
      }
   }
}

