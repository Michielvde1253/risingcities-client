package net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigMasteryChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigSecurityGradeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MasteryChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayfieldItemPermissionDTO;
   import net.bigpoint.util.LocaUtils;
   
   public class PlayfieldItemUiInfolayerContentVo extends AbstractUIInfolayerContentVo
   {
      protected var _data:ConfigPlayfieldItemDTO;
      
      private var _currentTimeStamp:Number;
      
      private var _permission:PlayfieldItemPermissionDTO;
      
      private var _masteryChallenge:MasteryChallengeDTO;
      
      private var _userLevel:int;
      
      private var _isReward:Boolean;
      
      private var _infoLayerConfigPlayfieldItemVo:InfoLayerConfigPlayfieldItemVo;
      
      public function PlayfieldItemUiInfolayerContentVo(param1:uint, param2:Point, param3:ConfigPlayfieldItemDTO, param4:MasteryChallengeDTO = null, param5:String = "", param6:Number = 0)
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         if(!(_loc7_ && Boolean(param1)))
         {
            super(param1,param2,param5);
            if(!(_loc7_ && Boolean(param2)))
            {
               this._data = param3;
               if(_loc8_ || Boolean(this))
               {
               }
               §§goto(addr77);
            }
            §§goto(addr67);
         }
         this._currentTimeStamp = param6;
         if(!(_loc7_ && Boolean(param2)))
         {
            addr67:
            this._masteryChallenge = param4;
            if(!_loc7_)
            {
               this._infoLayerConfigPlayfieldItemVo = new InfoLayerConfigPlayfieldItemVo(param3);
            }
            §§goto(addr77);
         }
         addr77:
      }
      
      override public function get headerString() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(LocaUtils);
         §§push("rcl.playfielditems.name");
         §§push("rcl.playfielditems.name.");
         if(!_loc2_)
         {
            §§push(§§pop() + this._data.localeId);
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§pop() + ".capital");
            }
         }
         return §§pop().getString(§§pop(),§§pop());
      }
      
      public function get userPermissionStock() : int
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._permission);
            if(_loc2_ || _loc1_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               §§push(this._permission);
            }
            return §§pop().permissionsLeft;
         }
         throw new RamaCityError("set the permission !");
      }
      
      public function get needsPermissions() : Boolean
      {
         return this._permission.config.initialPermissions > -1;
      }
      
      public function get buyablePermissionStock() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._permission);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                     throw new RamaCityError("set the permission !");
                  }
               }
               else
               {
                  §§push(this._permission);
                  if(_loc2_ && _loc1_)
                  {
                  }
                  addr85:
                  §§push(§§pop().config.buyCap);
                  if(_loc1_ || _loc1_)
                  {
                     §§goto(addr97);
                  }
               }
               §§goto(addr100);
            }
            §§push(§§pop().config);
            if(_loc1_ || _loc1_)
            {
               §§push(§§pop().buyCap);
               if(_loc1_)
               {
                  §§push(-1);
                  if(!(_loc2_ && _loc1_))
                  {
                     if(§§pop() != §§pop())
                     {
                        if(_loc1_ || _loc2_)
                        {
                           §§goto(addr85);
                           §§push(this._permission);
                        }
                        §§goto(addr100);
                     }
                  }
                  §§goto(addr97);
               }
               addr97:
               return §§pop() - this._permission.permissionsBought;
            }
            §§goto(addr85);
         }
         addr100:
         1;
         return §§pop();
      }
      
      public function get buyCap() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._permission);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§push(this._permission);
            }
            return §§pop().config.buyCap;
         }
         throw new RamaCityError("set the permission !");
      }
      
      public function set permission(param1:PlayfieldItemPermissionDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._permission = param1;
         }
      }
      
      public function get specialText() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._data);
            if(!_loc1_)
            {
               if(§§pop().tags.indexOf(ServerTagConstants.MYSTERY) != -1)
               {
                  if(!_loc1_)
                  {
                     §§push(LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.specials.mysterybuilding"));
                     if(!(_loc1_ && _loc1_))
                     {
                        return §§pop();
                     }
                     §§goto(addr77);
                  }
               }
               else
               {
                  §§push(this._data);
                  if(!(_loc1_ && Boolean(this)))
                  {
                     if(§§pop().tags.indexOf(ServerTagConstants.BUILDING_EVENTSQUARE) != -1)
                     {
                        if(_loc1_)
                        {
                        }
                        §§goto(addr111);
                     }
                     else
                     {
                        §§push(this._data);
                     }
                  }
               }
               addr107:
               addr111:
               return §§pop();
               §§push(LocaUtils.getString("rcl.fieldinfo.layer","rcl.fieldinfo.layer.cinema.text.available"));
            }
            if(§§pop().tags.indexOf(ServerTagConstants.CINEMA) != -1)
            {
               if(!(_loc1_ && Boolean(this)))
               {
                  §§goto(addr107);
               }
            }
            return null;
         }
         §§push(LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.specials.eventsquare"));
         if(!_loc1_)
         {
            addr77:
            return §§pop();
         }
         §§goto(addr111);
      }
      
      public function get configSecurityGrades() : Vector.<ConfigSecurityGradeDTO>
      {
         return this._data.configSecurityGrades.sort(MainLayerProxy.sortSecurityGradesOnOrderId);
      }
      
      public function get unlockLevel() : int
      {
         return this._data.unlockLevel;
      }
      
      public function set userLevel(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._userLevel = param1;
         }
      }
      
      public function get isUnlocked() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._userLevel);
            if(!(_loc1_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     throw new RamaCityError("set the userlevel !");
                  }
               }
            }
            §§goto(addr41);
         }
         addr41:
         this._userLevel;
         return §§pop() >= this._data.unlockLevel;
      }
      
      public function set isReward(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._isReward = param1;
         }
      }
      
      public function get isReward() : Boolean
      {
         return this._isReward;
      }
      
      public function get masteryChallenge() : MasteryChallengeDTO
      {
         return this._masteryChallenge;
      }
      
      public function get configMasteryChallenge() : ConfigMasteryChallengeDTO
      {
         return this._data.configMasteryChallengeDTO;
      }
      
      public function get isPremium() : Boolean
      {
         return this._data.isPremium;
      }
      
      public function get infoLayerConfigPlayfieldItemVo() : InfoLayerConfigPlayfieldItemVo
      {
         return this._infoLayerConfigPlayfieldItemVo;
      }
   }
}

