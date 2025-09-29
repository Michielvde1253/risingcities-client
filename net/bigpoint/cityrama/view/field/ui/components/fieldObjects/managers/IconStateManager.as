package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import com.greensock.TweenMax;
   import com.greensock.plugins.TransformAroundCenterPlugin;
   import com.greensock.plugins.TweenPlugin;
   import flash.display.Sprite;
   import flash.events.Event;
   import net.bigpoint.cityrama.constants.ServerRestrictionConstants;
   import net.bigpoint.cityrama.model.ApplicationModeProxy;
   import net.bigpoint.cityrama.model.field.interfaces.IImprovable;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.CitySquareFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.DecorationFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.MysteryBuildingObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ResidentialFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ShopFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.TownHallFieldObjectVo;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigMasteryChallengeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MasteryChallengeDTO;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIconStateManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   import net.bigpoint.util.RisingBitmap;
   
   public class IconStateManager implements IIconStateManager
   {
      protected static const LIB_FILE:String = "gui_infield_gui_mainmenue";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         LIB_FILE = "gui_infield_gui_mainmenue";
         if(_loc2_)
         {
         }
         §§goto(addr23);
      }
      
      protected static const LIB_DEFINITION:String = "gui_infield_buildingstates_icons";
      
      addr23:
      
      protected var _billboardObjectVo:BillboardObjectVo;
      
      protected var _iconData:IIcondataVo;
      
      protected var _iconContainer:Sprite;
      
      protected var _smartObjectContainer:SmartObjectContainer;
      
      protected var _isDirty:Boolean;
      
      protected var _currentIcon:Sprite;
      
      protected var _isPlaying:Boolean;
      
      private var _connectedToStreet:Boolean;
      
      private var _readyToActivate:Boolean;
      
      private var _readyToHarvest:Boolean;
      
      private var _masteryStepReady:Boolean;
      
      private var _readyToStepUp:Boolean;
      
      private var _idle:Boolean;
      
      private var _almostEmpty:Boolean;
      
      private var _townHallUpgradeReady:Boolean;
      
      private var _needsNeedIcon:Boolean;
      
      private var _improvement:Boolean;
      
      private var _improvementSlotsFull:Boolean;
      
      private var _improvementHasExpiredSlot:Boolean;
      
      private var _blockedByBoulder:Boolean;
      
      private var _blockedByObject:Boolean;
      
      private var _groundRestricted:Boolean;
      
      private var _harvestIcon:Sprite;
      
      private var _masteryIcon:Sprite;
      
      private var _groundRestrictedIcon:Sprite;
      
      private var _blockedByObjectIcon:Sprite;
      
      private var _notConnectedIcon:Sprite;
      
      private var _activationIcon:Sprite;
      
      private var _stepUpIcon:Sprite;
      
      private var _idleIcon:Sprite;
      
      private var _almostEmptyIcon:Sprite;
      
      private var _upgradeIcon:Sprite;
      
      private var _needBuildingIcon:Sprite;
      
      private var _emergencyIcon:Sprite;
      
      private var _improvementIcon:Sprite;
      
      private var _terrainTypeNeeded:String;
      
      public function IconStateManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      protected static function clear(param1:Sprite) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         while(param1.numChildren)
         {
            param1.removeChildAt(0);
            if(_loc3_ && Boolean(param1))
            {
               break;
            }
         }
      }
      
      public function prepareIconStateManager(param1:IIcondataVo, param2:Sprite, param3:SmartObjectContainer) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(this)))
         {
            TweenPlugin.activate([TransformAroundCenterPlugin]);
            if(_loc4_)
            {
               if(param1 is BillboardObjectVo)
               {
                  if(_loc4_ || Boolean(this))
                  {
                     this._billboardObjectVo = param1 as BillboardObjectVo;
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     §§goto(addr204);
                  }
                  addr133:
                  this._harvestIcon = new Sprite();
                  if(!_loc5_)
                  {
                     this._masteryIcon = new Sprite();
                     if(_loc4_)
                     {
                        this._stepUpIcon = new Sprite();
                        if(_loc4_)
                        {
                           §§goto(addr151);
                        }
                     }
                     this._upgradeIcon = new Sprite();
                     if(!_loc5_)
                     {
                        §§goto(addr174);
                     }
                  }
               }
               this._iconData = param1;
               if(_loc4_ || Boolean(this))
               {
                  this._iconContainer = param2;
                  if(!(_loc5_ && Boolean(param2)))
                  {
                     this._smartObjectContainer = param3;
                     if(_loc5_ && Boolean(param2))
                     {
                     }
                     §§goto(addr157);
                  }
                  this._smartObjectContainer.addEventListener(SmartObjectContainer.INVALIDATED,this.changeContainerHeight);
                  if(!(_loc5_ && Boolean(param2)))
                  {
                     this._billboardObjectVo.addEventListener(BillboardObjectVo.INVALIDATED,this.onDataChanged);
                     if(_loc4_)
                     {
                        this._notConnectedIcon = new Sprite();
                        if(_loc5_)
                        {
                        }
                        §§goto(addr151);
                     }
                     this._groundRestrictedIcon = new Sprite();
                     if(!_loc5_)
                     {
                        this._blockedByObjectIcon = new Sprite();
                        if(!_loc5_)
                        {
                           this._activationIcon = new Sprite();
                           if(_loc4_)
                           {
                              §§goto(addr133);
                           }
                        }
                     }
                     addr151:
                     this._idleIcon = new Sprite();
                     if(_loc4_)
                     {
                        addr157:
                        this._almostEmptyIcon = new Sprite();
                        if(_loc5_ && Boolean(this))
                        {
                        }
                        this._needBuildingIcon = new Sprite();
                        addr174:
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr204);
            }
            §§goto(addr198);
         }
         this._emergencyIcon = new Sprite();
         if(!(_loc5_ && Boolean(param2)))
         {
            addr198:
            this._improvementIcon = new Sprite();
            if(_loc4_)
            {
            }
            §§goto(addr204);
         }
         addr204:
         this.invalidateIconStateManager();
      }
      
      protected function changeContainerHeight(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.checkContainerPosition();
         }
      }
      
      protected function onDataChanged(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!this._isPlaying)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr22);
         }
         this.invalidateIconStateManager();
         addr22:
      }
      
      public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._improvement = false;
            if(!(_loc2_ && _loc3_))
            {
               §§push(this.useIcons());
               if(_loc3_ || _loc3_)
               {
                  §§push(!§§pop());
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!§§pop())
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           §§pop();
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
               }
               addr71:
               if(!§§pop())
               {
                  §§push(this._billboardObjectVo);
                  if(!_loc2_)
                  {
                     §§push(§§pop().currentMode);
                     if(!_loc2_)
                     {
                        if(§§pop() == "")
                        {
                           if(_loc3_)
                           {
                              §§push(this._isPlaying);
                              if(!(_loc2_ && _loc3_))
                              {
                                 if(§§pop())
                                 {
                                    if(!(_loc2_ && param1))
                                    {
                                       TweenMax.delayedCall(1,this.invalidateIconStateManager,[param1]);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          addr455:
                                       }
                                    }
                                    else
                                    {
                                       addr260:
                                       this.checkHarvestReady();
                                       if(!(_loc3_ || param1))
                                       {
                                          addr364:
                                          this.checkGroundRestrictions();
                                          if(_loc3_ || Boolean(this))
                                          {
                                             addr373:
                                             this.checkBlockedByGround();
                                             if(!(_loc2_ && param1))
                                             {
                                                addr382:
                                                this.checkConnected();
                                                if(!_loc2_)
                                                {
                                                   addr386:
                                                   §§push(this._billboardObjectVo);
                                                   if(_loc3_)
                                                   {
                                                      addr390:
                                                      §§push(§§pop() is ResidentialFieldObjectVo);
                                                      if(!(_loc2_ && _loc2_))
                                                      {
                                                         addr399:
                                                         if(!§§pop())
                                                         {
                                                            if(!_loc2_)
                                                            {
                                                               §§pop();
                                                               if(_loc3_ || param1)
                                                               {
                                                               }
                                                               §§goto(addr455);
                                                            }
                                                         }
                                                      }
                                                      addr422:
                                                      if(§§pop())
                                                      {
                                                         if(_loc2_ && _loc3_)
                                                         {
                                                         }
                                                         §§goto(addr455);
                                                      }
                                                      addr434:
                                                      this.setIcon();
                                                      if(!_loc2_)
                                                      {
                                                         addr438:
                                                      }
                                                      §§goto(addr455);
                                                   }
                                                }
                                             }
                                             addr430:
                                             this.checkNeedBuilding();
                                             if(!_loc2_)
                                             {
                                                §§goto(addr434);
                                             }
                                             else
                                             {
                                                addr464:
                                                this.checkImprovements();
                                                if(_loc2_ && _loc2_)
                                                {
                                                }
                                             }
                                             §§goto(addr475);
                                          }
                                       }
                                       this.setIcon();
                                    }
                                    §§goto(addr475);
                                    this.setIcon();
                                    if(!_loc2_)
                                    {
                                       addr289:
                                       §§goto(addr455);
                                    }
                                    else
                                    {
                                       §§goto(addr430);
                                    }
                                 }
                                 else
                                 {
                                    §§push(param1);
                                    if(_loc3_)
                                    {
                                       §§push(!§§pop());
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§push(§§pop());
                                          if(!_loc2_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc2_ && Boolean(this)))
                                                {
                                                   §§pop();
                                                   if(_loc3_)
                                                   {
                                                      §§push(this._billboardObjectVo);
                                                      if(!(_loc2_ && _loc3_))
                                                      {
                                                         §§push(§§pop().hideIconsForMoveMode);
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         §§goto(addr340);
                                                      }
                                                   }
                                                   §§goto(addr373);
                                                }
                                                §§goto(addr399);
                                             }
                                             §§goto(addr182);
                                          }
                                          §§goto(addr399);
                                       }
                                       §§push(!§§pop());
                                       if(_loc2_)
                                       {
                                       }
                                       §§goto(addr332);
                                    }
                                    §§push(!§§pop());
                                    if(_loc3_ || Boolean(this))
                                    {
                                       addr182:
                                       if(§§pop())
                                       {
                                          if(_loc3_)
                                          {
                                          }
                                          addr190:
                                          this._iconContainer.visible = true;
                                          if(_loc3_ || _loc3_)
                                          {
                                             §§push(this.checkRollOver());
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                if(!§§pop())
                                                {
                                                   if(!(_loc2_ && _loc3_))
                                                   {
                                                      this.checkConnected();
                                                      if(_loc3_)
                                                      {
                                                         this.checkGroundRestrictions();
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         §§goto(addr269);
                                                      }
                                                      addr251:
                                                      this.checkActivateReady();
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         §§goto(addr260);
                                                      }
                                                      §§goto(addr281);
                                                   }
                                                   §§goto(addr464);
                                                }
                                                §§goto(addr289);
                                             }
                                             else
                                             {
                                                addr332:
                                                §§push(§§pop());
                                                if(_loc2_ && _loc3_)
                                                {
                                                }
                                             }
                                             §§goto(addr422);
                                          }
                                          this.checkBlockedByGround();
                                          if(_loc3_ || Boolean(this))
                                          {
                                             this.checkUpgradeReady();
                                             if(_loc3_ || _loc2_)
                                             {
                                                §§goto(addr251);
                                             }
                                             §§goto(addr386);
                                          }
                                          §§goto(addr464);
                                       }
                                       else
                                       {
                                          §§push(param1);
                                          if(_loc2_ && Boolean(this))
                                          {
                                          }
                                       }
                                       addr340:
                                       if(§§pop())
                                       {
                                          if(_loc3_ || Boolean(this))
                                          {
                                             this._isDirty = true;
                                             if(_loc3_ || param1)
                                             {
                                                this._iconContainer.visible = false;
                                                if(!_loc2_)
                                                {
                                                   §§goto(addr364);
                                                }
                                                §§goto(addr455);
                                             }
                                          }
                                          §§goto(addr438);
                                       }
                                       else
                                       {
                                          this.animateIcon();
                                          if(_loc3_ || _loc3_)
                                          {
                                             §§goto(addr455);
                                          }
                                       }
                                       §§goto(addr475);
                                    }
                                    addr307:
                                    §§pop();
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§push(this._billboardObjectVo);
                                       if(_loc3_ || Boolean(this))
                                       {
                                          §§push(§§pop().hideIconsForMoveMode);
                                          if(!(_loc2_ && _loc3_))
                                          {
                                             §§goto(addr332);
                                          }
                                          §§goto(addr422);
                                       }
                                       §§goto(addr390);
                                    }
                                 }
                                 §§push(this._billboardObjectVo);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§goto(addr390);
                                    §§push(§§pop() is ShopFieldObjectVo);
                                 }
                                 §§goto(addr475);
                              }
                              §§push(§§pop());
                              if(!_loc2_)
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc2_)
                                    {
                                       §§goto(addr307);
                                    }
                                 }
                                 §§goto(addr340);
                              }
                              §§goto(addr399);
                           }
                           this._isDirty = true;
                           if(!_loc2_)
                           {
                              §§goto(addr190);
                           }
                           §§goto(addr382);
                        }
                        else
                        {
                           §§push(this._billboardObjectVo);
                        }
                     }
                     §§goto(addr459);
                  }
               }
               addr459:
               if(§§pop() == ApplicationModeProxy.MODE_IMPROVEMENT)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr464);
                  }
                  §§goto(addr260);
               }
               addr475:
               return;
               §§push(§§pop().currentMode);
            }
            §§push(this._billboardObjectVo.userInteractionLocked);
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§pop());
            }
            §§goto(addr71);
         }
         do
         {
            if(this._iconContainer.numChildren)
            {
               continue;
            }
            if(!_loc2_)
            {
               return;
            }
            §§goto(addr281);
         }
         while(this._iconContainer.removeChildAt(0), _loc3_ || _loc2_);
         
         §§goto(addr455);
      }
      
      private function checkRollOver() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._billboardObjectVo);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop() is ResidentialFieldObjectVo);
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§push(this._billboardObjectVo);
                        if(_loc1_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr79);
                  }
                  else
                  {
                     §§push(this._billboardObjectVo);
                     if(!(_loc1_ && _loc1_))
                     {
                        §§push(§§pop() is ShopFieldObjectVo);
                        if(_loc2_)
                        {
                           if(§§pop())
                           {
                              addr161:
                              if(_loc2_)
                              {
                                 addr128:
                                 §§push(this._billboardObjectVo);
                              }
                              this.checkNeedBuilding();
                              if(!_loc1_)
                              {
                                 §§goto(addr165);
                              }
                              else
                              {
                                 addr180:
                                 this._needsNeedIcon = false;
                              }
                           }
                           §§goto(addr183);
                        }
                     }
                  }
                  §§push((§§pop() as ShopFieldObjectVo).residentialRollOver);
                  if(!_loc1_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc1_ && _loc1_))
                        {
                           addr143:
                           this._iconContainer.visible = false;
                           if(_loc2_ || _loc1_)
                           {
                              §§goto(addr161);
                           }
                           §§goto(addr165);
                        }
                        §§goto(addr183);
                     }
                     §§goto(addr180);
                  }
               }
               §§goto(addr177);
            }
            §§push((§§pop() as ResidentialFieldObjectVo).shopRollOver);
            if(!(_loc1_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr128);
               }
               else
               {
                  this._needsNeedIcon = false;
                  if(_loc1_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr183);
            }
            §§goto(addr93);
         }
         this._iconContainer.visible = false;
         if(!(_loc1_ && _loc1_))
         {
            this.checkNeedBuilding();
            if(!(_loc1_ && _loc2_))
            {
               addr79:
               this.setIcon();
               if(!_loc1_)
               {
                  §§push(true);
                  if(!_loc1_)
                  {
                     addr93:
                     return §§pop();
                  }
               }
               else
               {
                  addr165:
                  this.setIcon();
                  if(_loc2_ || _loc2_)
                  {
                     §§push(true);
                     if(_loc2_)
                     {
                     }
                  }
                  else
                  {
                     addr183:
                     §§push(false);
                  }
               }
               return §§pop();
            }
            §§goto(addr143);
            §§goto(addr165);
         }
         else
         {
            §§goto(addr128);
         }
         return §§pop();
      }
      
      protected function setIcon() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Sprite = null;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§push(this._groundRestricted);
            if(_loc3_ || _loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_ && Boolean(this))
                  {
                     addr63:
                     _loc1_ = this._blockedByObjectIcon;
                  }
               }
               else
               {
                  §§push(this._blockedByObject);
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           this.setBlockedIcon();
                           if(!_loc2_)
                           {
                              §§goto(addr63);
                           }
                           else
                           {
                              addr505:
                              _loc1_ = this._almostEmptyIcon;
                           }
                        }
                        else
                        {
                           addr529:
                           §§push(this._billboardObjectVo.hasEmergency());
                           if(!_loc2_)
                           {
                              addr534:
                              §§push(!§§pop());
                           }
                        }
                     }
                     else
                     {
                        §§push(this._connectedToStreet);
                        if(_loc3_)
                        {
                           if(!§§pop())
                           {
                              if(_loc3_)
                              {
                                 this.setNotConnectedIcon();
                                 if(!_loc2_)
                                 {
                                    _loc1_ = this._notConnectedIcon;
                                 }
                                 else
                                 {
                                    §§goto(addr505);
                                 }
                              }
                              else
                              {
                                 addr289:
                                 _loc1_ = this._upgradeIcon;
                              }
                           }
                           else
                           {
                              §§push(this._needsNeedIcon);
                              if(!_loc2_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       this.setNeedBuildingIcon();
                                       if(!(_loc2_ && Boolean(_loc1_)))
                                       {
                                          _loc1_ = this._needBuildingIcon;
                                       }
                                       else
                                       {
                                          §§goto(addr529);
                                       }
                                    }
                                    else
                                    {
                                       addr428:
                                       this.setIdleIcon();
                                       if(_loc3_)
                                       {
                                          _loc1_ = this._idleIcon;
                                       }
                                    }
                                    addr545:
                                    _loc1_ = this._masteryIcon;
                                 }
                                 else
                                 {
                                    §§push(this._readyToActivate);
                                    if(_loc3_ || Boolean(_loc1_))
                                    {
                                       §§push(§§pop());
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§push(§§pop());
                                          if(_loc3_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc3_ || Boolean(this))
                                                {
                                                   §§pop();
                                                   if(!(_loc2_ && _loc2_))
                                                   {
                                                      §§push(this._billboardObjectVo);
                                                      if(_loc3_ || _loc3_)
                                                      {
                                                         §§push(§§pop().hasEmergency());
                                                         if(_loc3_ || Boolean(this))
                                                         {
                                                         }
                                                         addr397:
                                                         §§pop();
                                                         if(!_loc2_)
                                                         {
                                                            §§push(this._billboardObjectVo);
                                                            if(_loc3_ || Boolean(this))
                                                            {
                                                               §§push(§§pop().hasEmergency());
                                                               if(!(_loc2_ && Boolean(this)))
                                                               {
                                                                  addr417:
                                                                  §§push(!§§pop());
                                                                  if(!_loc2_)
                                                                  {
                                                                     addr420:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc3_ || Boolean(this))
                                                                        {
                                                                           §§goto(addr428);
                                                                        }
                                                                        else
                                                                        {
                                                                           addr473:
                                                                           §§push(this._billboardObjectVo);
                                                                           if(!(_loc2_ && Boolean(this)))
                                                                           {
                                                                              addr482:
                                                                              §§push(§§pop().hasEmergency());
                                                                              if(!(_loc2_ && _loc3_))
                                                                              {
                                                                                 §§push(!§§pop());
                                                                                 if(_loc3_ || _loc3_)
                                                                                 {
                                                                                    addr498:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(!_loc2_)
                                                                                       {
                                                                                          addr501:
                                                                                          this.setAlmostEmptyIcon();
                                                                                          if(!_loc3_)
                                                                                          {
                                                                                             §§goto(addr529);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(this._masteryStepReady);
                                                                                       if(_loc2_ && _loc3_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 addr519:
                                                                                 §§push(§§pop());
                                                                                 if(_loc3_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              addr526:
                                                                              §§pop();
                                                                              if(_loc3_)
                                                                              {
                                                                                 §§goto(addr529);
                                                                              }
                                                                              §§goto(addr545);
                                                                           }
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        §§push(this._almostEmpty);
                                                                        if(_loc3_ || _loc3_)
                                                                        {
                                                                        }
                                                                     }
                                                                     addr523:
                                                                     if(§§pop())
                                                                     {
                                                                        if(_loc3_)
                                                                        {
                                                                           §§goto(addr526);
                                                                        }
                                                                     }
                                                                  }
                                                               }
                                                               addr446:
                                                               §§push(§§pop());
                                                               if(_loc3_ || Boolean(this))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!(_loc2_ && _loc2_))
                                                                  {
                                                                     addr462:
                                                                     if(§§pop())
                                                                     {
                                                                        if(!(_loc2_ && _loc2_))
                                                                        {
                                                                           §§pop();
                                                                           if(_loc3_)
                                                                           {
                                                                              §§goto(addr473);
                                                                           }
                                                                           §§goto(addr501);
                                                                        }
                                                                        §§goto(addr526);
                                                                     }
                                                                     §§goto(addr498);
                                                                  }
                                                                  §§goto(addr523);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr505);
                                                      }
                                                      §§goto(addr529);
                                                   }
                                                   addr355:
                                                   this.setStepUpIcon();
                                                   if(!(_loc2_ && _loc2_))
                                                   {
                                                      addr364:
                                                      _loc1_ = this._stepUpIcon;
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr545);
                                                   }
                                                }
                                                addr282:
                                                if(§§pop())
                                                {
                                                   if(_loc3_)
                                                   {
                                                      this.setTownHallUpgradeIcon();
                                                      if(!_loc2_)
                                                      {
                                                         §§goto(addr289);
                                                      }
                                                   }
                                                   §§goto(addr364);
                                                }
                                                else
                                                {
                                                   §§push(this._readyToStepUp);
                                                   if(_loc3_)
                                                   {
                                                   }
                                                   §§goto(addr446);
                                                }
                                             }
                                             addr161:
                                             if(§§pop())
                                             {
                                                if(_loc3_ || _loc3_)
                                                {
                                                   this.setActivationIcon();
                                                   if(_loc3_ || _loc2_)
                                                   {
                                                      _loc1_ = this._activationIcon;
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr501);
                                                   }
                                                }
                                                else
                                                {
                                                   addr262:
                                                   §§push(this._billboardObjectVo);
                                                   if(_loc3_ || Boolean(_loc1_))
                                                   {
                                                      §§push(§§pop().hasEmergency());
                                                      if(_loc2_)
                                                      {
                                                      }
                                                      addr381:
                                                      §§push(§§pop());
                                                      if(_loc2_ && _loc2_)
                                                      {
                                                      }
                                                      §§goto(addr462);
                                                   }
                                                }
                                                §§goto(addr529);
                                             }
                                             else
                                             {
                                                §§push(this._readyToHarvest);
                                                if(_loc3_ || Boolean(this))
                                                {
                                                   §§push(§§pop());
                                                   if(!_loc2_)
                                                   {
                                                      §§push(§§pop());
                                                      if(!(_loc2_ && _loc2_))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(!(_loc2_ && Boolean(this)))
                                                            {
                                                               §§pop();
                                                               if(_loc3_)
                                                               {
                                                                  §§push(this._billboardObjectVo);
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§push(§§pop().hasEmergency());
                                                                     if(_loc3_)
                                                                     {
                                                                        §§push(!§§pop());
                                                                        if(_loc2_ && _loc2_)
                                                                        {
                                                                        }
                                                                        §§goto(addr446);
                                                                     }
                                                                     §§goto(addr282);
                                                                  }
                                                                  §§goto(addr482);
                                                               }
                                                               §§goto(addr355);
                                                            }
                                                            §§goto(addr417);
                                                         }
                                                      }
                                                      addr314:
                                                      if(§§pop())
                                                      {
                                                         if(_loc3_ || _loc2_)
                                                         {
                                                            §§pop();
                                                            if(_loc3_)
                                                            {
                                                               addr332:
                                                               §§push(this._billboardObjectVo);
                                                               if(!_loc2_)
                                                               {
                                                                  §§push(§§pop().hasEmergency());
                                                                  if(_loc3_ || Boolean(_loc1_))
                                                                  {
                                                                     addr344:
                                                                     §§push(!§§pop());
                                                                     if(_loc2_ && _loc2_)
                                                                     {
                                                                     }
                                                                     §§goto(addr417);
                                                                  }
                                                                  §§goto(addr420);
                                                               }
                                                               §§goto(addr482);
                                                            }
                                                            §§goto(addr355);
                                                         }
                                                         §§goto(addr482);
                                                      }
                                                      if(§§pop())
                                                      {
                                                         if(_loc3_)
                                                         {
                                                            §§goto(addr355);
                                                         }
                                                         else
                                                         {
                                                            addr543:
                                                            this.setMasteryIcon();
                                                         }
                                                         §§goto(addr545);
                                                      }
                                                      else
                                                      {
                                                         §§push(this._idle);
                                                         if(!(_loc2_ && Boolean(this)))
                                                         {
                                                            §§push(§§pop());
                                                            if(_loc2_)
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr417);
                                                      }
                                                   }
                                                   §§goto(addr381);
                                                }
                                             }
                                             §§goto(addr519);
                                          }
                                          addr389:
                                          if(§§pop())
                                          {
                                             if(!(_loc2_ && _loc2_))
                                             {
                                                §§goto(addr397);
                                             }
                                             §§goto(addr482);
                                          }
                                          §§goto(addr420);
                                       }
                                       §§push(§§pop());
                                       if(_loc3_ || _loc3_)
                                       {
                                          §§push(§§pop());
                                          if(!(_loc2_ && Boolean(this)))
                                          {
                                             §§goto(addr314);
                                          }
                                          §§goto(addr389);
                                       }
                                    }
                                    addr229:
                                    if(§§pop())
                                    {
                                       if(_loc3_)
                                       {
                                          this.setHarvestIcon();
                                          if(_loc3_ || Boolean(_loc1_))
                                          {
                                             _loc1_ = this._harvestIcon;
                                          }
                                          else
                                          {
                                             §§goto(addr332);
                                          }
                                       }
                                       §§goto(addr428);
                                    }
                                    else
                                    {
                                       §§push(this._townHallUpgradeReady);
                                       if(!_loc2_)
                                       {
                                          §§push(§§pop());
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                    }
                                    §§goto(addr417);
                                 }
                              }
                              §§goto(addr534);
                           }
                        }
                        §§push(!§§pop());
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           §§goto(addr282);
                        }
                        §§goto(addr420);
                     }
                     if(§§pop())
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           §§goto(addr543);
                        }
                        §§goto(addr545);
                     }
                  }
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
                              §§goto(addr262);
                           }
                           §§goto(addr505);
                        }
                        §§goto(addr344);
                     }
                     §§goto(addr282);
                  }
                  §§goto(addr420);
               }
               §§goto(addr549);
            }
            §§push(!§§pop());
            if(_loc3_)
            {
               §§goto(addr161);
            }
            §§goto(addr229);
         }
         this.setGroundRestrictedIcon();
         if(_loc3_)
         {
            _loc1_ = this._groundRestrictedIcon;
            if(_loc2_)
            {
            }
            §§goto(addr556);
         }
         else
         {
            §§goto(addr545);
         }
         if(_loc3_ || _loc3_)
         {
            §§goto(addr651);
         }
         addr653:
      }
      
      private function setImprovementIcon() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = null;
         do
         {
            if(this._improvementIcon.numChildren)
            {
               continue;
            }
            if(_loc3_ || _loc3_)
            {
               break;
            }
            if(this._improvementHasExpiredSlot)
            {
               if(!_loc2_)
               {
                  addr105:
                  _loc1_ += "AndExpired";
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr117);
            }
            this._improvementIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,_loc1_,true));
            §§goto(addr117);
         }
         while(this._improvementIcon.removeChildAt(0), !_loc2_);
         
         §§push(this._improvement);
         if(!_loc2_)
         {
            if(§§pop())
            {
               if(_loc3_)
               {
                  §§push(this._improvementSlotsFull);
                  if(!(_loc2_ && _loc3_))
                  {
                     if(§§pop())
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           §§push("ImprovementSlotsFull");
                           if(_loc3_ || _loc3_)
                           {
                              _loc1_ = §§pop();
                              if(_loc3_ || _loc2_)
                              {
                                 §§goto(addr83);
                              }
                              §§goto(addr108);
                           }
                        }
                     }
                     else
                     {
                        §§push("ImprovementSlotsEmpty");
                        if(!_loc2_)
                        {
                           _loc1_ = §§pop();
                           if(!_loc2_)
                           {
                              §§goto(addr97);
                           }
                        }
                     }
                     §§goto(addr105);
                  }
               }
               §§goto(addr105);
            }
            addr117:
            return;
         }
         §§goto(addr99);
      }
      
      private function animateIcon() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._currentIcon == this._harvestIcon);
            if(!(_loc2_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc1_ || _loc1_)
                  {
                     §§pop();
                     if(!_loc2_)
                     {
                        §§push(this._currentIcon == this._emergencyIcon);
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  this._isPlaying = true;
                  if(!_loc2_)
                  {
                     TweenMax.to(this._currentIcon.getChildAt(0),0.25,{"transformAroundCenter":{
                        "scaleX":1.3,
                        "scaleY":1.3
                     }});
                     if(_loc1_)
                     {
                     }
                  }
               }
               TweenMax.to(this._currentIcon.getChildAt(0),0.25,{
                  "transformAroundCenter":{
                     "scaleX":0,
                     "scaleY":0
                  },
                  "delay":0.25,
                  "onComplete":this.resetPlaying
               });
               if(_loc1_ || _loc2_)
               {
               }
            }
            §§goto(addr116);
         }
         this._currentIcon = null;
         addr116:
      }
      
      private function resetPlaying() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._isPlaying = false;
         }
      }
      
      protected function checkContainerPosition() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:* = NaN;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         if(_loc4_ || Boolean(_loc3_))
         {
            §§push(this._billboardObjectVo);
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(§§pop().isInBaseMode);
               if(_loc4_)
               {
                  if(§§pop())
                  {
                     if(!_loc5_)
                     {
                        this._iconContainer.x = this._billboardObjectVo.baseIconOffset.x + this._iconContainer.width / 2;
                        if(!_loc5_)
                        {
                           this._iconContainer.y = this._billboardObjectVo.baseIconOffset.y;
                           if(_loc4_)
                           {
                           }
                        }
                        addr255:
                        this._iconContainer.x = this._smartObjectContainer.currentImage.x + this._smartObjectContainer.currentImage.width / 2;
                        if(_loc4_ || Boolean(this))
                        {
                           this._iconContainer.y = this._smartObjectContainer.currentImage.y - 55;
                           §§goto(addr366);
                        }
                     }
                     addr206:
                     §§push(this._iconContainer.x == this._iconContainer.width / 2);
                     if(_loc4_)
                     {
                        if(§§pop())
                        {
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              §§pop();
                              if(!_loc5_)
                              {
                                 addr229:
                                 §§push(this._iconContainer.y == 0);
                              }
                              §§goto(addr255);
                           }
                        }
                     }
                  }
                  else
                  {
                     §§push(this._billboardObjectVo);
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop().currentBuildAsset);
                        if(!_loc5_)
                        {
                           §§push(1);
                           if(_loc4_ || Boolean(_loc3_))
                           {
                              if(§§pop() == §§pop())
                              {
                                 addr140:
                                 if(_loc4_ || Boolean(this))
                                 {
                                    this._iconContainer.x = this._billboardObjectVo.placementIconOffset.x + this._iconContainer.width / 2;
                                    if(_loc4_ || Boolean(_loc1_))
                                    {
                                       this._iconContainer.y = this._billboardObjectVo.placementIconOffset.y;
                                       if(_loc4_)
                                       {
                                          §§goto(addr206);
                                       }
                                    }
                                    addr237:
                                    §§push(this._smartObjectContainer);
                                    if(_loc4_ || Boolean(_loc1_))
                                    {
                                       if(§§pop().currentImage)
                                       {
                                          if(_loc4_ || Boolean(_loc2_))
                                          {
                                             §§goto(addr255);
                                          }
                                          §§goto(addr300);
                                       }
                                       else
                                       {
                                          §§push(36);
                                       }
                                       §§goto(addr351);
                                    }
                                    addr330:
                                    §§push(§§pop().height - _loc2_);
                                    if(_loc4_)
                                    {
                                       §§push(-§§pop());
                                       if(_loc4_ || Boolean(_loc1_))
                                       {
                                       }
                                       §§goto(addr351);
                                    }
                                    addr351:
                                    _loc3_ = §§pop();
                                    if(_loc4_)
                                    {
                                       this._iconContainer.x = 0;
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    addr366:
                                    if(_loc5_)
                                    {
                                       addr300:
                                       §§push(this._billboardObjectVo);
                                    }
                                    return;
                                    §§push(§§pop());
                                 }
                                 this._iconContainer.x = this._billboardObjectVo.constructionIconOffset.x + this._iconContainer.width / 2;
                                 if(!(_loc5_ && Boolean(_loc3_)))
                                 {
                                    this._iconContainer.y = this._billboardObjectVo.constructionIconOffset.y;
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§goto(addr206);
                                    }
                                    §§goto(addr229);
                                 }
                                 §§goto(addr237);
                              }
                              else
                              {
                                 §§push(this._billboardObjectVo);
                                 if(!(_loc5_ && Boolean(this)))
                                 {
                                    §§push(§§pop().currentBuildAsset);
                                    if(_loc4_)
                                    {
                                       §§push(2);
                                    }
                                 }
                              }
                           }
                           if(§§pop() == §§pop())
                           {
                              if(_loc4_)
                              {
                                 §§goto(addr140);
                              }
                           }
                           else
                           {
                              this._iconContainer.x = this._billboardObjectVo.iconOffset.x + this._iconContainer.width / 2;
                              if(!_loc5_)
                              {
                                 this._iconContainer.y = this._billboardObjectVo.iconOffset.y;
                                 if(_loc4_)
                                 {
                                    §§goto(addr206);
                                 }
                              }
                           }
                           §§goto(addr300);
                        }
                        §§push(§§pop());
                        if(!(_loc5_ && Boolean(_loc1_)))
                        {
                           _loc1_ = §§pop();
                           if(!_loc5_)
                           {
                              §§goto(addr300);
                           }
                           addr328:
                           §§goto(addr330);
                           §§push(this._smartObjectContainer);
                        }
                        §§goto(addr351);
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc4_)
                  {
                     §§goto(addr237);
                  }
                  §§goto(addr300);
               }
               §§goto(addr366);
            }
            §§push((§§pop().configPlayfieldItemVo.sizeX + this._billboardObjectVo.configPlayfieldItemVo.sizeY) / 2);
            if(!_loc5_)
            {
               §§push(§§pop() * _loc1_);
               if(_loc4_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(!_loc5_)
                  {
                     _loc2_ = §§pop();
                     if(!_loc5_)
                     {
                        §§goto(addr328);
                     }
                  }
                  §§goto(addr351);
               }
            }
            §§goto(addr237);
         }
         this._iconContainer.y = _loc3_ - 60;
         §§goto(addr366);
      }
      
      protected function checkConnected() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._billboardObjectVo);
            if(_loc1_ || _loc2_)
            {
               §§push(§§pop() is DecorationFieldObjectVo);
               if(_loc1_ || _loc1_)
               {
                  if(!§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                     addr114:
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           this._iconContainer.visible = true;
                           if(_loc2_ && _loc2_)
                           {
                           }
                           §§goto(addr132);
                        }
                     }
                     §§goto(addr128);
                  }
                  addr65:
                  if(§§pop())
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr128);
                  }
                  else
                  {
                     §§push(this._billboardObjectVo);
                     if(!_loc2_)
                     {
                        addr83:
                        §§push(§§pop().isConnectedToStreet);
                        if(_loc1_ || _loc2_)
                        {
                           §§goto(addr91);
                        }
                        §§goto(addr114);
                     }
                  }
               }
               §§pop();
               if(!(_loc2_ && _loc1_))
               {
                  §§push(this._billboardObjectVo);
                  if(!(_loc2_ && _loc2_))
                  {
                     §§push(§§pop() is CitySquareFieldObjectVo);
                     if(!_loc2_)
                     {
                        §§goto(addr65);
                     }
                     addr91:
                     if(!§§pop())
                     {
                        if(!_loc2_)
                        {
                           addr94:
                           this._connectedToStreet = false;
                           if(_loc2_ && _loc1_)
                           {
                           }
                           addr128:
                           §§goto(addr132);
                        }
                        addr111:
                        §§push(this._billboardObjectVo);
                     }
                     else
                     {
                        this._connectedToStreet = true;
                     }
                     §§goto(addr132);
                  }
                  §§goto(addr83);
               }
               §§goto(addr94);
            }
            §§goto(addr114);
            §§push(§§pop().hideIconsForMoveMode);
         }
         this._connectedToStreet = true;
         if(_loc2_)
         {
            §§goto(addr111);
         }
         addr132:
      }
      
      private function checkNeedBuilding() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._needsNeedIcon = false;
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(this._billboardObjectVo);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop() is ResidentialFieldObjectVo);
                  if(!(_loc2_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           §§push(this._billboardObjectVo);
                           if(!_loc2_)
                           {
                              §§push((§§pop() as ResidentialFieldObjectVo).hasThisNeed);
                              if(_loc1_)
                              {
                                 §§goto(addr253);
                              }
                              if(§§pop())
                              {
                                 if(_loc1_)
                                 {
                                    this._iconContainer.visible = true;
                                    if(_loc2_)
                                    {
                                    }
                                    §§goto(addr253);
                                 }
                                 addr156:
                                 §§push(this._billboardObjectVo);
                                 if(_loc2_ && _loc1_)
                                 {
                                 }
                                 §§push(§§pop().hideIconsForMoveMode);
                                 if(_loc1_)
                                 {
                                    §§goto(addr195);
                                 }
                              }
                              addr94:
                              §§push(this._billboardObjectVo);
                              if(_loc1_)
                              {
                                 §§push((§§pop() as ResidentialFieldObjectVo).shopRollOver);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc2_)
                                       {
                                          this._iconContainer.visible = true;
                                          if(!(_loc2_ && _loc1_))
                                          {
                                             this._needsNeedIcon = true;
                                             if(_loc1_ || _loc1_)
                                             {
                                             }
                                          }
                                          else
                                          {
                                             addr183:
                                             §§push(this._billboardObjectVo);
                                             if(_loc2_ && _loc2_)
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr156);
                                       }
                                       §§goto(addr156);
                                    }
                                    §§goto(addr253);
                                 }
                                 else
                                 {
                                    addr148:
                                    if(§§pop())
                                    {
                                       if(!(_loc2_ && _loc1_))
                                       {
                                          §§goto(addr156);
                                       }
                                       §§goto(addr203);
                                    }
                                 }
                                 §§goto(addr253);
                              }
                              §§goto(addr195);
                           }
                        }
                        this._needsNeedIcon = true;
                        if(_loc1_ || _loc2_)
                        {
                           §§goto(addr94);
                        }
                        §§goto(addr195);
                     }
                     else
                     {
                        §§push(this._billboardObjectVo);
                        if(_loc2_)
                        {
                        }
                     }
                     §§push((§§pop() as ShopFieldObjectVo).satisfiesThisNeed);
                     if(_loc1_ || Boolean(this))
                     {
                        if(§§pop())
                        {
                           if(_loc1_ || _loc1_)
                           {
                              §§goto(addr183);
                           }
                           addr244:
                           this._iconContainer.visible = true;
                           if(_loc1_)
                           {
                           }
                        }
                        §§goto(addr253);
                     }
                     §§goto(addr195);
                  }
                  §§goto(addr236);
               }
               §§push(§§pop() is ShopFieldObjectVo);
               if(_loc1_)
               {
                  §§goto(addr148);
               }
               addr236:
               if(§§pop())
               {
                  if(_loc1_ || Boolean(this))
                  {
                     §§goto(addr244);
                  }
               }
               §§goto(addr253);
            }
            this._needsNeedIcon = true;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr195);
            }
         }
         this._needsNeedIcon = true;
         addr253:
         if(§§pop())
         {
            if(_loc1_ || _loc2_)
            {
               §§push(this._billboardObjectVo);
               if(!(_loc2_ && _loc2_))
               {
                  §§push(§§pop().hideIconsForMoveMode);
                  if(_loc1_)
                  {
                  }
                  addr195:
                  if(§§pop())
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        addr203:
                        this._iconContainer.visible = true;
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
                  §§push((this._billboardObjectVo as ShopFieldObjectVo).residentialRollOver);
               }
            }
         }
      }
      
      protected function useIcons() : Boolean
      {
         return this._iconData.useIcons;
      }
      
      protected function checkActivateReady() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this._readyToActivate = this._billboardObjectVo.isReadyToInaugurate;
         }
      }
      
      private function checkHarvestReady() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this._readyToHarvest = this._billboardObjectVo.isHarvestReady;
         }
      }
      
      private function checkMasteryStepReady() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:MasteryChallengeDTO = null;
         var _loc2_:ConfigMasteryChallengeDTO = null;
         if(_loc3_ || Boolean(_loc1_))
         {
            §§push(this._billboardObjectVo);
            if(!(_loc4_ && _loc3_))
            {
               if(§§pop() is ResidentialFieldObjectVo)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr67:
                  _loc1_ = (this._billboardObjectVo as ResidentialFieldObjectVo).buildingDTO.currentMasteryChallenge;
                  addr65:
                  if(!_loc4_)
                  {
                     if(!_loc1_)
                     {
                     }
                  }
                  _loc2_ = (this._billboardObjectVo as ResidentialFieldObjectVo).buildingDTO.config.configMasteryChallengeDTO;
                  for(; _loc2_ != null; _loc2_ = _loc2_.nextChallenge)
                  {
                     if(_loc2_.id == _loc1_.id)
                     {
                        if(!_loc4_)
                        {
                           if(_loc1_.currentProgress < _loc2_.targetProgress)
                           {
                              continue;
                           }
                           if(_loc4_ && Boolean(_loc2_))
                           {
                              break;
                           }
                        }
                        this._masteryStepReady = true;
                        if(_loc3_)
                        {
                           return;
                        }
                     }
                  }
               }
               §§goto(addr134);
            }
            §§goto(addr54);
         }
         §§push(this._billboardObjectVo);
         if(!(_loc4_ && Boolean(this)))
         {
            addr54:
            if((§§pop() as ResidentialFieldObjectVo).buildingDTO)
            {
               §§goto(addr65);
            }
            addr134:
            this._masteryStepReady = false;
            return;
         }
         §§goto(addr67);
      }
      
      private function checkUpgradeReady() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this._billboardObjectVo is TownHallFieldObjectVo)
            {
               if(_loc2_ && _loc2_)
               {
               }
               addr95:
            }
            else
            {
               this._townHallUpgradeReady = false;
            }
            §§goto(addr99);
         }
         §§push(this);
         if(!(_loc2_ && Boolean(this)))
         {
            addr83:
            §§push(this._billboardObjectVo);
            if(_loc1_)
            {
               §§push((§§pop() as TownHallFieldObjectVo).isReadyForUpgrade());
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(_loc1_ || _loc2_)
                  {
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§pop();
                        }
                     }
                     §§goto(addr87);
                  }
               }
               addr86:
               addr87:
               §§pop()._townHallUpgradeReady = §§pop();
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr95);
               }
               addr99:
               return;
               §§push(!§§pop());
            }
            §§push(§§pop().isUnderConstruction());
            if(!_loc2_)
            {
               §§goto(addr86);
            }
            §§goto(addr87);
         }
         §§goto(addr83);
         §§push(this._billboardObjectVo);
      }
      
      private function checkStepUpReady() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._readyToStepUp = this._billboardObjectVo.isReadyForNextConstructionStep();
         }
      }
      
      private function checkIdle() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this._billboardObjectVo);
            if(_loc2_ || _loc1_)
            {
               if(§§pop().buildingDTO == null)
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     this._idle = false;
                     if(_loc2_ || _loc2_)
                     {
                        return;
                     }
                  }
                  else
                  {
                     addr85:
                     §§push(this._billboardObjectVo);
                     if(_loc2_)
                     {
                        addr120:
                        §§push(§§pop() is ProductionFieldObjectVo);
                        if(_loc2_)
                        {
                           addr93:
                           if(§§pop())
                           {
                              if(_loc2_ || _loc1_)
                              {
                                 this._idle = (this._billboardObjectVo as ProductionFieldObjectVo).isIdle;
                                 if(_loc1_ && Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr153);
                           }
                           else
                           {
                              §§push(this._billboardObjectVo);
                           }
                        }
                        if(§§pop())
                        {
                           if(!(_loc1_ && _loc1_))
                           {
                              addr135:
                              this._idle = (this._billboardObjectVo as ShopFieldObjectVo).isIdle;
                              if(_loc1_ && Boolean(this))
                              {
                              }
                           }
                           §§goto(addr153);
                        }
                     }
                  }
               }
               else
               {
                  §§push(this._billboardObjectVo);
                  if(_loc2_ || _loc1_)
                  {
                     §§push(§§pop().isUnderConstruction());
                     if(!(_loc1_ && Boolean(this)))
                     {
                        if(!§§pop())
                        {
                           if(!_loc1_)
                           {
                              §§goto(addr85);
                           }
                           §§goto(addr135);
                        }
                        else
                        {
                           this._idle = false;
                        }
                        §§goto(addr153);
                     }
                     §§goto(addr93);
                  }
               }
            }
            §§goto(addr120);
            §§push(§§pop() is ShopFieldObjectVo);
         }
         addr153:
      }
      
      private function checkAlmostIdle() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            if(this._billboardObjectVo is ShopFieldObjectVo)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  this._almostEmpty = (this._billboardObjectVo as ShopFieldObjectVo).isAlmostEmpty;
               }
            }
         }
      }
      
      private function checkImprovements() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:IImprovable = null;
         var _loc2_:ImprovementVo = null;
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            §§push(this._billboardObjectVo);
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               §§push(§§pop() is IImprovable);
               if(_loc6_ || Boolean(_loc1_))
               {
                  §§push(§§pop());
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     if(§§pop())
                     {
                        if(!_loc5_)
                        {
                           §§pop();
                           if(_loc6_ || _loc3_)
                           {
                           }
                           §§goto(addr151);
                        }
                        addr143:
                        §§pop();
                        if(!(_loc5_ && Boolean(_loc1_)))
                        {
                           addr151:
                           §§push(this._billboardObjectVo);
                           if(!_loc5_)
                           {
                              addr164:
                              §§push(§§pop().hasEmergency());
                              if(_loc6_ || Boolean(_loc1_))
                              {
                                 addr163:
                                 §§push(!§§pop());
                              }
                              if(§§pop())
                              {
                                 if(!_loc5_)
                                 {
                                    addr167:
                                    this._improvement = true;
                                    if(_loc6_)
                                    {
                                       this._iconContainer.visible = true;
                                    }
                                 }
                                 addr176:
                                 §§push(this._billboardObjectVo);
                              }
                              else
                              {
                                 this._improvement = false;
                                 if(_loc6_ || Boolean(this))
                                 {
                                    this._iconContainer.visible = false;
                                 }
                              }
                              §§goto(addr271);
                           }
                           §§goto(addr178);
                        }
                        §§goto(addr167);
                     }
                     addr79:
                     §§push(§§pop());
                     if(_loc5_)
                     {
                     }
                     addr106:
                     if(§§pop())
                     {
                        if(!(_loc5_ && Boolean(_loc1_)))
                        {
                           §§pop();
                           if(!(_loc5_ && Boolean(_loc3_)))
                           {
                              §§push(this._billboardObjectVo);
                              if(_loc6_)
                              {
                                 §§push(§§pop().isExpansionObject);
                                 if(!_loc5_)
                                 {
                                    addr136:
                                    §§push(!§§pop());
                                    if(_loc6_)
                                    {
                                    }
                                    §§goto(addr143);
                                 }
                                 §§goto(addr163);
                              }
                              addr178:
                              _loc1_ = §§pop() as IImprovable;
                              if(!_loc5_)
                              {
                                 this._improvementSlotsFull = _loc1_.numFreeImprovementSlots == 0;
                                 if(_loc6_ || _loc3_)
                                 {
                                    this._improvementHasExpiredSlot = false;
                                 }
                              }
                              for each(_loc2_ in _loc1_.currentImprovements)
                              {
                                 if(_loc6_ || Boolean(this))
                                 {
                                    §§push(_loc2_.runtime);
                                    if(!(_loc5_ && Boolean(_loc1_)))
                                    {
                                       if(§§pop() != -1)
                                       {
                                          if(_loc6_)
                                          {
                                          }
                                          addr248:
                                          this._improvementHasExpiredSlot = true;
                                          break;
                                       }
                                       continue;
                                    }
                                    addr235:
                                    if(§§pop() > this._billboardObjectVo.currentTimeStamp)
                                    {
                                       continue;
                                    }
                                    if(_loc5_)
                                    {
                                    }
                                    §§goto(addr248);
                                 }
                                 §§goto(addr235);
                                 §§push(_loc2_.expirationTime);
                              }
                              addr271:
                              return;
                           }
                           §§goto(addr176);
                        }
                     }
                     if(§§pop())
                     {
                        if(!_loc5_)
                        {
                           §§goto(addr143);
                        }
                        §§goto(addr163);
                     }
                     §§goto(addr164);
                  }
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                        §§pop();
                        if(!_loc5_)
                        {
                           §§push(this._billboardObjectVo);
                           if(!(_loc5_ && Boolean(this)))
                           {
                              §§push(§§pop().isUnderConstruction());
                              if(_loc6_)
                              {
                              }
                              §§goto(addr163);
                           }
                           §§goto(addr151);
                        }
                        §§goto(addr176);
                     }
                     addr100:
                     §§push(!§§pop());
                     if(_loc5_)
                     {
                     }
                     §§goto(addr163);
                  }
                  §§push(§§pop());
                  if(_loc5_)
                  {
                  }
                  §§goto(addr106);
               }
               addr71:
               §§push(§§pop());
               if(_loc6_ || Boolean(_loc2_))
               {
                  §§goto(addr79);
               }
               §§goto(addr136);
            }
            addr68:
            §§push(§§pop().isConnectedToStreet);
            if(!_loc5_)
            {
               §§goto(addr71);
            }
            §§goto(addr100);
         }
         §§push(this._billboardObjectVo);
         if(!_loc5_)
         {
            §§goto(addr68);
         }
         §§goto(addr151);
      }
      
      protected function checkGroundRestrictions() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._groundRestricted = this._billboardObjectVo.isRestrictedByGround;
            if(_loc1_ || Boolean(this))
            {
               §§push(this._groundRestricted);
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        this._terrainTypeNeeded = this._billboardObjectVo.terrainTypeNeeded;
                        if(_loc1_)
                        {
                           §§push(this._terrainTypeNeeded);
                           if(!_loc2_)
                           {
                              §§push(ServerRestrictionConstants.BUILDINGLAND);
                              if(_loc1_)
                              {
                                 §§push(§§pop() == §§pop());
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§push(!§§pop());
                                    if(_loc1_ || Boolean(this))
                                    {
                                       §§push(§§pop());
                                       if(!(_loc2_ && _loc1_))
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc1_)
                                             {
                                                §§pop();
                                                if(!_loc2_)
                                                {
                                                   §§push(this._terrainTypeNeeded);
                                                   if(!_loc2_)
                                                   {
                                                      §§push(ServerRestrictionConstants.SEA);
                                                      if(_loc1_)
                                                      {
                                                         §§push(§§pop() == §§pop());
                                                         if(_loc1_ || _loc2_)
                                                         {
                                                            §§push(!§§pop());
                                                            if(_loc1_ || _loc1_)
                                                            {
                                                            }
                                                            addr415:
                                                            §§pop();
                                                            if(_loc1_ || Boolean(this))
                                                            {
                                                            }
                                                         }
                                                         addr440:
                                                         if(§§pop())
                                                         {
                                                            if(!_loc2_)
                                                            {
                                                               this._groundRestricted = false;
                                                               if(_loc1_)
                                                               {
                                                                  addr448:
                                                               }
                                                            }
                                                         }
                                                         else
                                                         {
                                                            addr452:
                                                            if(this._billboardObjectVo.hideIconsForMoveMode)
                                                            {
                                                               if(_loc2_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                      }
                                                      addr228:
                                                      §§push(§§pop() == §§pop());
                                                      if(!_loc2_)
                                                      {
                                                         addr231:
                                                         §§push(!§§pop());
                                                         if(!(_loc2_ && Boolean(this)))
                                                         {
                                                            addr239:
                                                            §§push(§§pop());
                                                            if(_loc1_)
                                                            {
                                                            }
                                                            addr371:
                                                            if(§§pop())
                                                            {
                                                               if(_loc1_)
                                                               {
                                                               }
                                                            }
                                                            addr406:
                                                            if(§§pop())
                                                            {
                                                               if(_loc2_ && _loc2_)
                                                               {
                                                               }
                                                            }
                                                            §§goto(addr440);
                                                         }
                                                         §§push(!§§pop());
                                                         if(!(_loc2_ && Boolean(this)))
                                                         {
                                                            addr282:
                                                            §§push(§§pop());
                                                            if(!(_loc2_ && _loc1_))
                                                            {
                                                               addr290:
                                                               if(§§pop())
                                                               {
                                                                  if(_loc1_)
                                                                  {
                                                                     addr293:
                                                                     §§pop();
                                                                     if(_loc1_)
                                                                     {
                                                                        §§push(this._terrainTypeNeeded);
                                                                        if(!_loc2_)
                                                                        {
                                                                           addr300:
                                                                           §§push(ServerRestrictionConstants.SPRING);
                                                                           if(!(_loc2_ && _loc1_))
                                                                           {
                                                                              addr309:
                                                                              §§push(§§pop() == §§pop());
                                                                              if(_loc2_ && _loc2_)
                                                                              {
                                                                              }
                                                                              §§goto(addr452);
                                                                           }
                                                                        }
                                                                        addr381:
                                                                        §§push(ServerRestrictionConstants.SNOW);
                                                                        if(!(_loc2_ && _loc2_))
                                                                        {
                                                                           addr390:
                                                                           §§push(§§pop() == §§pop());
                                                                           if(!(_loc2_ && _loc1_))
                                                                           {
                                                                              §§push(!§§pop());
                                                                              if(!(_loc2_ && _loc2_))
                                                                              {
                                                                                 §§goto(addr406);
                                                                              }
                                                                           }
                                                                           §§goto(addr452);
                                                                        }
                                                                        addr427:
                                                                        §§push(§§pop() == §§pop());
                                                                        if(_loc2_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  addr437:
                                                                  §§push(!§§pop());
                                                                  if(_loc1_)
                                                                  {
                                                                  }
                                                                  §§goto(addr452);
                                                               }
                                                               §§push(§§pop());
                                                               if(!(_loc2_ && Boolean(this)))
                                                               {
                                                                  if(§§pop())
                                                                  {
                                                                     if(!_loc2_)
                                                                     {
                                                                        §§pop();
                                                                        if(_loc1_)
                                                                        {
                                                                           §§push(this._terrainTypeNeeded);
                                                                           if(_loc1_ || _loc1_)
                                                                           {
                                                                           }
                                                                           addr425:
                                                                           §§goto(addr427);
                                                                           §§push(ServerRestrictionConstants.MOUNTAIN);
                                                                        }
                                                                        §§goto(addr448);
                                                                     }
                                                                  }
                                                                  addr368:
                                                                  §§push(§§pop());
                                                                  if(_loc1_)
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            §§goto(addr371);
                                                         }
                                                         §§goto(addr440);
                                                      }
                                                      §§goto(addr415);
                                                   }
                                                   addr179:
                                                   §§push(ServerRestrictionConstants.RIVER);
                                                   if(_loc1_ || _loc1_)
                                                   {
                                                      §§push(§§pop() == §§pop());
                                                      if(!_loc2_)
                                                      {
                                                         §§push(!§§pop());
                                                         if(_loc1_)
                                                         {
                                                            addr194:
                                                            §§push(§§pop());
                                                            if(_loc1_ || Boolean(this))
                                                            {
                                                               addr202:
                                                               if(§§pop())
                                                               {
                                                                  if(_loc1_)
                                                                  {
                                                                  }
                                                                  §§goto(addr231);
                                                               }
                                                            }
                                                            §§goto(addr239);
                                                         }
                                                         addr245:
                                                         §§pop();
                                                         if(!(_loc2_ && _loc2_))
                                                         {
                                                            §§push(this._terrainTypeNeeded);
                                                            if(!(_loc2_ && Boolean(this)))
                                                            {
                                                               addr262:
                                                               §§push(ServerRestrictionConstants.CLAYPIT);
                                                               if(!(_loc2_ && Boolean(this)))
                                                               {
                                                                  §§push(§§pop() == §§pop());
                                                                  if(!_loc2_)
                                                                  {
                                                                     §§goto(addr231);
                                                                  }
                                                                  §§goto(addr415);
                                                               }
                                                               §§goto(addr309);
                                                            }
                                                            §§goto(addr425);
                                                         }
                                                      }
                                                      §§goto(addr282);
                                                   }
                                                   §§goto(addr390);
                                                }
                                                addr208:
                                                §§push(this._terrainTypeNeeded);
                                                if(!_loc2_)
                                                {
                                                   §§push(ServerRestrictionConstants.FARMLAND);
                                                   if(!(_loc2_ && _loc1_))
                                                   {
                                                      §§goto(addr228);
                                                   }
                                                   §§goto(addr309);
                                                }
                                             }
                                             addr374:
                                             §§pop();
                                             if(!_loc2_)
                                             {
                                                addr377:
                                                §§push(this._terrainTypeNeeded);
                                                if(!_loc2_)
                                                {
                                                   §§goto(addr381);
                                                }
                                                §§goto(addr425);
                                             }
                                          }
                                          §§push(§§pop());
                                          if(!_loc2_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc2_ && _loc1_))
                                                {
                                                   §§pop();
                                                   if(_loc2_)
                                                   {
                                                   }
                                                   §§goto(addr377);
                                                }
                                                §§goto(addr231);
                                             }
                                             addr156:
                                             §§push(§§pop());
                                             if(_loc1_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!(_loc2_ && Boolean(this)))
                                                   {
                                                      §§pop();
                                                      if(!_loc2_)
                                                      {
                                                         §§push(this._terrainTypeNeeded);
                                                         if(!(_loc2_ && Boolean(this)))
                                                         {
                                                            §§goto(addr179);
                                                         }
                                                         §§goto(addr300);
                                                      }
                                                   }
                                                   §§goto(addr239);
                                                }
                                                §§goto(addr194);
                                             }
                                             §§goto(addr290);
                                          }
                                          §§goto(addr202);
                                       }
                                       if(§§pop())
                                       {
                                          if(!_loc2_)
                                          {
                                             §§goto(addr245);
                                          }
                                          §§goto(addr440);
                                       }
                                       §§goto(addr282);
                                    }
                                    §§push(!§§pop());
                                    if(!_loc2_)
                                    {
                                       §§goto(addr290);
                                    }
                                    §§goto(addr374);
                                 }
                                 addr360:
                                 §§push(!§§pop());
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§goto(addr368);
                                 }
                                 §§goto(addr239);
                              }
                              addr352:
                              §§push(§§pop() == §§pop());
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§goto(addr360);
                              }
                              §§goto(addr437);
                           }
                           §§push(ServerRestrictionConstants.FISHINGGROUND);
                           if(_loc1_ || _loc1_)
                           {
                              §§goto(addr352);
                           }
                           §§goto(addr381);
                        }
                        addr455:
                        this._iconContainer.visible = true;
                     }
                     §§goto(addr425);
                     §§push(this._terrainTypeNeeded);
                  }
                  return;
               }
               §§pop();
               if(_loc1_)
               {
                  §§goto(addr208);
               }
               §§goto(addr455);
            }
         }
         §§push(this._terrainTypeNeeded);
         if(_loc1_)
         {
            §§push(ServerRestrictionConstants.COAST);
            if(_loc1_ || Boolean(this))
            {
               §§push(§§pop() == §§pop());
               if(_loc1_ || _loc1_)
               {
                  §§push(!§§pop());
                  if(_loc1_ || _loc1_)
                  {
                     §§goto(addr156);
                  }
                  §§goto(addr245);
               }
               §§goto(addr293);
            }
            §§goto(addr390);
         }
         §§goto(addr262);
      }
      
      protected function checkBlockedByGround() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._blockedByObject = this._billboardObjectVo.isBlockedByObject;
            if(_loc2_ && Boolean(this))
            {
            }
            addr91:
            this._iconContainer.visible = true;
            §§goto(addr95);
         }
         this._blockedByBoulder = this._billboardObjectVo.isBlockedByBoulder;
         if(_loc1_ || _loc2_)
         {
            §§push(this._billboardObjectVo.hideIconsForMoveMode);
            if(!_loc2_)
            {
               §§push(§§pop());
               if(!(_loc2_ && _loc1_))
               {
                  if(§§pop())
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr88);
               }
               §§pop();
               if(!_loc2_)
               {
                  §§push(this._blockedByObject);
                  if(_loc2_ && _loc1_)
                  {
                  }
                  addr88:
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr95);
               }
               addr95:
               return;
            }
            §§goto(addr88);
            §§push(§§pop());
         }
         §§goto(addr91);
      }
      
      private function setGroundRestrictedIcon() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         do
         {
            if(this._groundRestrictedIcon.numChildren)
            {
               continue;
            }
            if(!(_loc3_ && Boolean(this)))
            {
               var _loc1_:* = this._terrainTypeNeeded;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§push(ServerRestrictionConstants.SEA);
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     §§push(_loc1_);
                     if(!_loc3_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc2_ || _loc3_)
                           {
                              §§push(0);
                              if(_loc3_)
                              {
                                 addr277:
                              }
                           }
                           else
                           {
                              addr430:
                              §§push(7);
                              if(!(_loc3_ && _loc2_))
                              {
                                 addr438:
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerRestrictionConstants.COAST);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(_loc1_);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc2_)
                                    {
                                       §§push(1);
                                       if(!_loc3_)
                                       {
                                          §§goto(addr277);
                                       }
                                       else
                                       {
                                          addr349:
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr430);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerRestrictionConstants.FARMLAND);
                                    if(_loc2_ || Boolean(_loc1_))
                                    {
                                       §§push(_loc1_);
                                       if(_loc2_ || _loc3_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!_loc3_)
                                             {
                                                §§push(2);
                                                if(!(_loc2_ || _loc2_))
                                                {
                                                   addr407:
                                                }
                                             }
                                             else
                                             {
                                                addr375:
                                                §§push(5);
                                                if(!(_loc2_ || Boolean(_loc1_)))
                                                {
                                                   addr446:
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerRestrictionConstants.RIVER);
                                             if(_loc2_)
                                             {
                                             }
                                          }
                                       }
                                    }
                                    addr335:
                                    §§push(_loc1_);
                                    if(_loc2_)
                                    {
                                    }
                                    if(§§pop() === §§pop())
                                    {
                                       addr443:
                                       §§push(8);
                                       if(_loc2_)
                                       {
                                          §§goto(addr446);
                                       }
                                    }
                                    else
                                    {
                                       §§push(9);
                                    }
                                 }
                              }
                              addr319:
                              if(§§pop() === §§pop())
                              {
                                 if(_loc2_)
                                 {
                                    §§push(3);
                                    if(_loc2_ || _loc2_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr430);
                                 }
                              }
                              else
                              {
                                 §§push(ServerRestrictionConstants.CLAYPIT);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr335);
                                 }
                                 addr393:
                                 §§push(_loc1_);
                                 if(!_loc3_)
                                 {
                                    addr396:
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerRestrictionConstants.MOUNTAIN);
                                       if(_loc2_)
                                       {
                                          §§push(_loc1_);
                                          if(_loc2_)
                                          {
                                             if(§§pop() === §§pop())
                                             {
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   §§goto(addr430);
                                                }
                                             }
                                             else
                                             {
                                                §§push(ServerRestrictionConstants.SNOW);
                                             }
                                          }
                                       }
                                       addr441:
                                       §§push(_loc1_);
                                    }
                                    §§goto(addr443);
                                 }
                                 §§goto(addr335);
                              }
                           }
                           addr359:
                           §§push(_loc1_);
                           if(_loc2_ || Boolean(this))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr375);
                                 }
                                 else
                                 {
                                    §§goto(addr430);
                                 }
                              }
                              else
                              {
                                 §§push(ServerRestrictionConstants.FISHINGGROUND);
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§goto(addr393);
                                 }
                                 §§goto(addr441);
                              }
                           }
                           §§goto(addr335);
                        }
                        §§goto(addr451);
                     }
                     if(§§pop() === §§pop())
                     {
                        if(!_loc3_)
                        {
                           §§push(4);
                           if(_loc2_ || _loc3_)
                           {
                              §§goto(addr349);
                           }
                           else
                           {
                              §§goto(addr446);
                           }
                        }
                        §§goto(addr451);
                     }
                     else
                     {
                        §§push(ServerRestrictionConstants.SPRING);
                        if(_loc2_ || _loc2_)
                        {
                           §§goto(addr359);
                        }
                        §§goto(addr393);
                     }
                  }
                  §§push(_loc1_);
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr319);
                  }
                  §§goto(addr396);
               }
               §§push(6);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr407);
               }
               else
               {
                  §§goto(addr438);
               }
            }
            §§goto(addr451);
         }
         while(this._groundRestrictedIcon.removeChildAt(0), _loc2_ || _loc2_);
         
         addr451:
         switch(§§pop())
         {
            case 0:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsSeaGround",true));
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  break;
               }
               addr194:
               break;
            case 1:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsCoastGround",true));
               if(_loc2_)
               {
                  break;
               }
               break loop0;
            case 2:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsFarmlandGround",true));
               if(!(_loc3_ && _loc3_))
               {
                  break;
               }
               addr122:
               break;
            case 3:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsDockGround",true));
               if(!(_loc3_ && _loc2_))
               {
                  break;
               }
               addr140:
               break;
            case 4:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsClayGround",true));
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr122);
               }
               else
               {
                  §§goto(addr140);
               }
            case 5:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsSpringGround",true));
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr140);
               }
               break;
            case 6:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsFishingGround",true));
               if(_loc2_ || _loc3_)
               {
                  break loop0;
               }
               break;
            case 7:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsMountainGround",true));
               if(!(_loc3_ && _loc3_))
               {
                  break;
               }
               §§goto(addr194);
               break;
            case 8:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsSnowGround",true));
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr194);
               }
               break;
            default:
               this._groundRestrictedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedsNormalGround",true));
               if(_loc2_ || Boolean(this))
               {
               }
         }
      }
      
      private function setBlockedIcon() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         do
         {
            if(!this._blockedByObjectIcon.numChildren)
            {
               if(!(_loc2_ && _loc2_))
               {
                  if(this._blockedByBoulder)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr72:
                     break;
                  }
                  this._blockedByObjectIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"BlockedByObject",true));
                  break;
               }
               this._blockedByObjectIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"BlockedByBoulder",true));
               if(_loc1_)
               {
                  §§goto(addr72);
               }
               break;
            }
            this._blockedByObjectIcon.removeChildAt(0);
         }
         while(!(_loc2_ && _loc2_));
         
      }
      
      private function setNotConnectedIcon() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         do
         {
            if(!this._notConnectedIcon.numChildren)
            {
               if(!_loc2_)
               {
                  break;
               }
               §§goto(addr48);
            }
            this._notConnectedIcon.removeChildAt(0);
         }
         while(!(_loc2_ && _loc2_));
         
         this._notConnectedIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NoStreetConnection",true));
         addr48:
      }
      
      private function setActivationIcon() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         do
         {
            if(!this._activationIcon.numChildren)
            {
               if(_loc2_ || _loc2_)
               {
                  if(this._billboardObjectVo is ResidentialFieldObjectVo)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        this._activationIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"MoveIn",true));
                        if(_loc2_ || _loc2_)
                        {
                           break;
                        }
                     }
                     break;
                  }
                  this._activationIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"Inaugurate",true));
                  §§goto(addr85);
               }
               break;
            }
            this._activationIcon.removeChildAt(0);
         }
         while(!_loc1_);
         
         addr85:
      }
      
      private function setHarvestIcon() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         do
         {
            if(this._harvestIcon.numChildren)
            {
               continue;
            }
            if(_loc2_ || Boolean(this))
            {
               §§push(this._billboardObjectVo);
               if(!_loc1_)
               {
                  addr98:
                  §§push(§§pop() is ResidentialFieldObjectVo);
                  if(_loc2_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(!_loc1_)
                        {
                           §§push(this._billboardObjectVo);
                           if(!_loc1_)
                           {
                              §§push((§§pop() as ResidentialFieldObjectVo).willBeUpgradeReadyOnNextHarvest);
                              if(_loc2_)
                              {
                                 §§push(!§§pop());
                                 if(!_loc1_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(!_loc1_)
                                       {
                                          §§pop();
                                          if(_loc2_ || Boolean(this))
                                          {
                                             §§push(this._billboardObjectVo);
                                             if(!(_loc2_ || Boolean(this)))
                                             {
                                                addr191:
                                                §§push((§§pop() as ProductionFieldObjectVo).upgradeReadyOnNextHarvest);
                                                if(_loc2_)
                                                {
                                                }
                                                §§goto(addr284);
                                             }
                                             addr196:
                                             if(!§§pop())
                                             {
                                                if(_loc1_ && _loc2_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                this._harvestIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ProductionUpgradeHarvest",true));
                                                if(_loc1_ && _loc2_)
                                                {
                                                   this._harvestIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"TownHallHarvestReady",true));
                                                   addr249:
                                                   if(!_loc1_)
                                                   {
                                                      addr267:
                                                   }
                                                }
                                             }
                                             §§goto(addr284);
                                          }
                                          addr153:
                                          break;
                                       }
                                    }
                                 }
                                 §§goto(addr246);
                              }
                              addr110:
                              if(§§pop())
                              {
                                 if(!_loc1_)
                                 {
                                    this._harvestIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ResidentialMasteryReady",true));
                                    if(_loc2_ || _loc2_)
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 this._harvestIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ResidentialHarvestReady",true));
                                 if(_loc2_ || _loc1_)
                                 {
                                 }
                              }
                              §§goto(addr153);
                           }
                           else
                           {
                              addr242:
                              §§push(§§pop() is TownHallFieldObjectVo);
                              if(_loc2_)
                              {
                                 addr246:
                                 if(§§pop())
                                 {
                                    if(!_loc1_)
                                    {
                                       §§goto(addr249);
                                    }
                                    §§goto(addr267);
                                 }
                                 else
                                 {
                                    §§push(this._billboardObjectVo);
                                 }
                                 §§goto(addr284);
                              }
                           }
                           addr272:
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                              }
                           }
                           §§goto(addr284);
                        }
                        this._harvestIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"MysteryBuildingHarvestReady",true));
                        addr284:
                        return;
                     }
                     §§push(this._billboardObjectVo);
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(§§pop() is ProductionFieldObjectVo);
                        if(_loc2_)
                        {
                           if(§§pop())
                           {
                              if(!_loc1_)
                              {
                                 §§push(this._billboardObjectVo);
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§goto(addr191);
                                 }
                                 else
                                 {
                                    §§goto(addr242);
                                 }
                              }
                              §§goto(addr267);
                           }
                           else
                           {
                              §§push(this._billboardObjectVo);
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§goto(addr242);
                              }
                           }
                        }
                        §§goto(addr196);
                     }
                     §§goto(addr272);
                     §§push(§§pop() is MysteryBuildingObjectVo);
                  }
                  if(§§pop())
                  {
                     if(_loc2_ || _loc1_)
                     {
                        §§push(this._masteryStepReady);
                        if(_loc2_)
                        {
                           §§goto(addr110);
                        }
                        else
                        {
                           §§goto(addr196);
                        }
                     }
                     break;
                  }
                  this._harvestIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ResidentialUpgradeHarvest",true));
                  if(_loc2_)
                  {
                     break;
                  }
                  §§goto(addr249);
               }
               §§push((§§pop() as ResidentialFieldObjectVo).buildingDTO.currentMasteryChallenge == null);
               if(_loc2_ || _loc2_)
               {
                  §§push(!§§pop());
                  if(_loc2_)
                  {
                  }
                  §§goto(addr196);
               }
               §§goto(addr98);
            }
            this._harvestIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ProductionHarvestReady",true));
            if(!_loc1_)
            {
               §§goto(addr196);
            }
            else
            {
               §§goto(addr267);
            }
         }
         while(this._harvestIcon.removeChildAt(0), !_loc1_);
         
         §§goto(addr191);
      }
      
      private function setMasteryIcon() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         do
         {
            if(!this._masteryIcon.numChildren)
            {
               if(_loc2_ || _loc2_)
               {
                  break;
               }
               §§goto(addr54);
            }
            this._masteryIcon.removeChildAt(0);
         }
         while(_loc2_);
         
         if(this._billboardObjectVo is ResidentialFieldObjectVo)
         {
            if(_loc2_)
            {
               §§goto(addr54);
            }
         }
         addr54:
         this._masteryIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"MasteryStepFinished",true));
      }
      
      private function setTownHallUpgradeIcon() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            if(this._billboardObjectVo is TownHallFieldObjectVo)
            {
            }
            §§goto(addr68);
         }
         do
         {
            if(!this._upgradeIcon.numChildren)
            {
               if(_loc2_)
               {
                  this._upgradeIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"TownHallUpgrade",true));
               }
               break;
            }
            this._upgradeIcon.removeChildAt(0);
         }
         while(_loc2_ || _loc2_);
         
         addr68:
      }
      
      private function setStepUpIcon() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         do
         {
            if(!this._stepUpIcon.numChildren)
            {
               if(_loc1_)
               {
                  break;
               }
               §§goto(addr48);
            }
            this._stepUpIcon.removeChildAt(0);
         }
         while(_loc1_ || _loc2_);
         
         this._stepUpIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ConstructionStepReady",true));
         addr48:
      }
      
      private function setIdleIcon() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         do
         {
            if(!this._idleIcon.numChildren)
            {
               if(_loc2_ || Boolean(this))
               {
                  §§push(this._billboardObjectVo);
                  if(!(_loc1_ && _loc1_))
                  {
                     addr128:
                     §§push(§§pop() is ProductionFieldObjectVo);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        if(§§pop())
                        {
                           if(!_loc1_)
                           {
                              §§push(this._billboardObjectVo);
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                           addr145:
                           return;
                           addr123:
                        }
                        else
                        {
                           §§push(this._billboardObjectVo);
                        }
                        §§push(§§pop() is ShopFieldObjectVo);
                     }
                     if(§§pop())
                     {
                        if(!(_loc1_ && _loc2_))
                        {
                           addr136:
                           this._idleIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ShopIdle",true));
                        }
                     }
                     §§goto(addr145);
                  }
                  §§push((§§pop() as ProductionFieldObjectVo).upgradeReady);
                  if(!_loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           this._idleIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ProductionUpgradeIdle",true));
                           if(!(_loc1_ && Boolean(this)))
                           {
                              break;
                           }
                           §§goto(addr123);
                        }
                        else
                        {
                           §§goto(addr136);
                        }
                     }
                     else
                     {
                        this._idleIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ProductionIdle",true));
                        if(!_loc1_)
                        {
                           §§goto(addr145);
                        }
                     }
                  }
                  else
                  {
                     §§goto(addr128);
                  }
                  §§goto(addr145);
               }
               break;
            }
            this._idleIcon.removeChildAt(0);
         }
         while(_loc2_ || Boolean(this));
         
         §§goto(addr145);
      }
      
      private function setAlmostEmptyIcon() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         do
         {
            if(!this._almostEmptyIcon.numChildren)
            {
               if(_loc2_)
               {
                  break;
               }
               §§goto(addr44);
            }
            this._almostEmptyIcon.removeChildAt(0);
         }
         while(_loc2_);
         
         this._almostEmptyIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"ShopAlmostEmpty",true));
         addr44:
      }
      
      private function setNeedBuildingIcon() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         do
         {
            if(!this._needBuildingIcon.numChildren)
            {
               if(_loc2_)
               {
                  break;
               }
               §§goto(addr44);
            }
            this._needBuildingIcon.removeChildAt(0);
         }
         while(!_loc1_);
         
         this._needBuildingIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"NeedBuildingIcon",true));
         addr44:
      }
   }
}

