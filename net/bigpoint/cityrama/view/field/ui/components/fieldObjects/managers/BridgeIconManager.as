package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import com.greensock.plugins.TransformAroundCenterPlugin;
   import com.greensock.plugins.TweenPlugin;
   import flash.display.Sprite;
   import net.bigpoint.cityrama.model.field.vo.BridgeFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.PlayfieldSwitchFieldObjectVo;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   import net.bigpoint.util.RisingBitmap;
   
   public class BridgeIconManager extends IconStateManager
   {
      private var _bridgeDataVo:BridgeFieldObjectVo;
      
      private var _repairMeIcon:Sprite;
      
      private var _switchToCoastalIcon:Sprite;
      
      private var _switchToMainIcon:Sprite;
      
      public function BridgeIconManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this._repairMeIcon = new Sprite();
            if(!_loc2_)
            {
               this._switchToCoastalIcon = new Sprite();
               if(_loc1_)
               {
               }
            }
            this._switchToMainIcon = new Sprite();
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         super();
         addr47:
      }
      
      override public function prepareIconStateManager(param1:IIcondataVo, param2:Sprite, param3:SmartObjectContainer) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            TweenPlugin.activate([TransformAroundCenterPlugin]);
            if(_loc5_)
            {
            }
            §§goto(addr84);
         }
         this._bridgeDataVo = param1 as BridgeFieldObjectVo;
         if(_loc4_)
         {
            _iconData = param1;
            if(_loc4_ || Boolean(param3))
            {
               _iconContainer = param2;
               if(!_loc5_)
               {
                  _smartObjectContainer = param3;
                  if(_loc4_)
                  {
                     _smartObjectContainer.addEventListener(SmartObjectContainer.INVALIDATED,changeContainerHeight);
                     if(_loc5_)
                     {
                     }
                  }
               }
               addr73:
               this.invalidateIconStateManager();
               if(_loc5_ && Boolean(param1))
               {
               }
               §§goto(addr84);
            }
            §§goto(addr82);
         }
         this.prepIcons();
         if(!_loc5_)
         {
            §§goto(addr73);
         }
         addr82:
         this.checkContainerPosition();
         addr84:
      }
      
      override protected function checkContainerPosition() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._bridgeDataVo);
            if(!_loc2_)
            {
               if(§§pop().currentPlayfieldId == HorizionSettingsVo.CITY_PLAYFIELD_ID)
               {
                  if(_loc2_)
                  {
                  }
                  addr59:
               }
               else
               {
                  §§push(this._bridgeDataVo);
               }
               §§goto(addr76);
            }
            if(§§pop().currentPlayfieldId == HorizionSettingsVo.COASTAL_PLAYFIELD_ID)
            {
               if(_loc1_)
               {
                  addr68:
                  _iconContainer.x = 154;
                  if(_loc1_)
                  {
                     _iconContainer.y = -340;
                  }
               }
            }
            §§goto(addr76);
         }
         _iconContainer.x = -266;
         if(!(_loc2_ && _loc1_))
         {
            _iconContainer.y = -100;
            if(!(_loc1_ || _loc2_))
            {
               §§goto(addr68);
            }
            addr76:
            return;
         }
         §§goto(addr59);
      }
      
      override public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            §§push(!useIcons());
            if(_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr41);
            }
            §§pop();
            if(_loc3_)
            {
            }
            §§goto(addr42);
         }
         addr41:
         if(§§pop())
         {
            addr42:
            do
            {
               if(_iconContainer.numChildren)
               {
                  continue;
               }
               if(_loc3_ || _loc2_)
               {
                  break;
               }
            }
            while(_iconContainer.removeChildAt(0), !(_loc2_ && _loc3_));
            
            return;
         }
         if(!_iconData.hideIconsForMoveMode)
         {
            if(!_loc2_)
            {
               _isDirty = true;
               if(!(_loc2_ && _loc3_))
               {
                  _iconContainer.visible = true;
                  if(!_loc2_)
                  {
                     this.setIcon();
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
               else
               {
                  addr121:
                  _iconContainer.visible = false;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr133);
         }
         else
         {
            _isDirty = true;
            if(_loc3_)
            {
               §§goto(addr121);
            }
         }
         this.setIcon();
         addr133:
         _iconData.userInteractionLocked;
      }
      
      override protected function setIcon() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Sprite = null;
         §§push(this._bridgeDataVo);
         loop0:
         while(true)
         {
            var _loc2_:* = §§pop().state;
            if(_loc3_ || Boolean(_loc2_))
            {
               §§push(PlayfieldSwitchFieldObjectVo.STATE_DONE);
               if(!_loc4_)
               {
                  if(§§pop() === _loc2_)
                  {
                     if(_loc3_)
                     {
                        §§push(0);
                        if(!(_loc3_ || Boolean(this)))
                        {
                           addr124:
                        }
                     }
                     addr142:
                     switch(§§pop())
                     {
                        case 0:
                           §§push(this._bridgeDataVo);
                           if(!_loc4_)
                           {
                              if(§§pop().currentPlayfieldId == HorizionSettingsVo.CITY_PLAYFIELD_ID)
                              {
                                 if(_loc3_)
                                 {
                                    _loc1_ = this._switchToCoastalIcon;
                                    if(_loc4_ && Boolean(this))
                                    {
                                    }
                                    addr159:
                                    _iconContainer.addChild(_loc1_);
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       addr182:
                                       _iconContainer.mouseEnabled = _currentIcon != null;
                                       if(!_loc4_)
                                       {
                                          addr190:
                                          _isDirty = false;
                                       }
                                    }
                                    break loop0;
                                 }
                                 break;
                              }
                              §§push(this._bridgeDataVo);
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 if(§§pop().currentPlayfieldId == HorizionSettingsVo.COASTAL_PLAYFIELD_ID)
                                 {
                                    if(!_loc4_)
                                    {
                                       _loc1_ = this._switchToMainIcon;
                                    }
                                 }
                                 break;
                              }
                           }
                           continue;
                        case 1:
                           _loc1_ = this._repairMeIcon;
                           break;
                        case 2:
                        default:
                           _loc1_ = null;
                     }
                     if(_loc1_ != null)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           _currentIcon = _loc1_;
                           if(!_loc4_)
                           {
                              §§goto(addr159);
                           }
                           §§goto(addr190);
                        }
                        break;
                     }
                     _currentIcon = null;
                     if(_loc4_)
                     {
                     }
                     break;
                     §§goto(addr182);
                  }
                  else
                  {
                     §§push(PlayfieldSwitchFieldObjectVo.STATE_IN_PROGRESS);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     addr127:
                     if(§§pop() !== _loc2_)
                     {
                        §§push(3);
                     }
                     §§goto(addr142);
                  }
               }
               if(§§pop() === _loc2_)
               {
                  if(!_loc4_)
                  {
                     §§push(1);
                     if(!_loc4_)
                     {
                        §§goto(addr124);
                     }
                     else
                     {
                        addr137:
                     }
                  }
                  §§goto(addr142);
               }
               else
               {
                  §§goto(addr127);
                  §§push(PlayfieldSwitchFieldObjectVo.STATE_BLOCKED);
               }
            }
            §§push(2);
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr137);
            }
            §§goto(addr142);
         }
      }
      
      private function prepIcons() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         loop0:
         do
         {
            if(this._switchToMainIcon.numChildren)
            {
               continue;
            }
            if(_loc2_ || _loc1_)
            {
               while(true)
               {
                  if(!this._switchToCoastalIcon.numChildren)
                  {
                     if(!(_loc1_ && _loc1_))
                     {
                        break loop0;
                     }
                     addr122:
                     this._repairMeIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"repairBridge",true));
                     §§goto(addr131);
                  }
                  this._switchToCoastalIcon.removeChildAt(0);
                  if(!_loc2_)
                  {
                     break loop0;
                  }
               }
            }
            this._switchToCoastalIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"switchTo101",true));
            if(!(_loc1_ && _loc2_))
            {
               this._switchToMainIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"switchTo100",true));
               if(_loc2_ || _loc1_)
               {
               }
               addr131:
               return;
            }
            §§goto(addr122);
         }
         while(this._switchToMainIcon.removeChildAt(0), !_loc1_);
         
         do
         {
            if(this._repairMeIcon.numChildren)
            {
               continue;
            }
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr83);
            }
            §§goto(addr122);
         }
         while(this._repairMeIcon.removeChildAt(0), _loc2_ || Boolean(this));
         
         §§goto(addr122);
      }
   }
}

