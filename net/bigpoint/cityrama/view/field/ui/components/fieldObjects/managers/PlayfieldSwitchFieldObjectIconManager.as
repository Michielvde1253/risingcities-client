package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.Sprite;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.PlayfieldSwitchFieldObjectVo;
   import net.bigpoint.cityrama.model.horizon.vo.HorizionSettingsVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   import net.bigpoint.util.RisingBitmap;
   
   public class PlayfieldSwitchFieldObjectIconManager extends IconStateManager
   {
      private var _iconDefault:Sprite;
      
      private var _iconInProgress:Sprite;
      
      private var _dataVo:PlayfieldSwitchFieldObjectVo;
      
      public function PlayfieldSwitchFieldObjectIconManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this._iconDefault = new Sprite();
            if(!(_loc2_ && _loc2_))
            {
               this._iconInProgress = new Sprite();
               if(_loc1_)
               {
               }
               §§goto(addr41);
            }
         }
         super();
         addr41:
      }
      
      override public function prepareIconStateManager(param1:IIcondataVo, param2:Sprite, param3:SmartObjectContainer) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            this._dataVo = param1 as PlayfieldSwitchFieldObjectVo;
            if(_loc5_ || Boolean(this))
            {
               _billboardObjectVo = param1 as BillboardObjectVo;
               if(_loc5_ || Boolean(param3))
               {
                  _iconData = param1;
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr90);
            }
            _iconContainer = param2;
            if(!(_loc4_ && Boolean(param1)))
            {
               _smartObjectContainer = param3;
               if(!_loc4_)
               {
                  _smartObjectContainer.addEventListener(SmartObjectContainer.INVALIDATED,changeContainerHeight);
                  if(_loc5_)
                  {
                     this.prepIcons();
                     if(_loc5_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr90);
         }
         this.checkContainerPosition();
         addr90:
         this.invalidateIconStateManager();
         if(_loc4_ && Boolean(param3))
         {
         }
      }
      
      override protected function checkContainerPosition() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            _iconContainer.x = 0;
            if(_loc1_ || _loc1_)
            {
            }
            §§goto(addr40);
         }
         _iconContainer.y = -150;
         addr40:
      }
      
      override public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(!useIcons());
            if(!_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               addr40:
               if(§§pop())
               {
                  addr41:
                  while(true)
                  {
                     if(!_iconContainer.numChildren)
                     {
                        if(!_loc3_)
                        {
                           return;
                        }
                        addr78:
                        _isDirty = true;
                        if(!_loc3_)
                        {
                           _iconContainer.visible = true;
                           if(_loc2_ || _loc3_)
                           {
                              this.setIcon();
                              if(!(_loc2_ || Boolean(this)))
                              {
                                 break;
                              }
                           }
                        }
                     }
                     else
                     {
                        _iconContainer.removeChildAt(0);
                        if(_loc2_ || param1)
                        {
                           continue;
                        }
                     }
                     §§goto(addr132);
                  }
                  addr130:
                  this.setIcon();
                  §§goto(addr132);
               }
               if(!_iconData.hideIconsForMoveMode)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§goto(addr78);
                  }
                  else
                  {
                     addr120:
                     _iconContainer.visible = false;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  addr132:
                  return;
               }
               _isDirty = true;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr120);
               }
               §§goto(addr130);
            }
            §§pop();
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr41);
         }
         §§goto(addr40);
         §§push(_iconData.userInteractionLocked);
      }
      
      override protected function setIcon() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Sprite = null;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(!this._dataVo)
            {
            }
            §§goto(addr128);
         }
         var _loc2_:* = this._dataVo.state;
         if(!_loc4_)
         {
            §§push(PlayfieldSwitchFieldObjectVo.STATE_DONE);
            if(!(_loc4_ && _loc3_))
            {
               §§push(_loc2_);
               if(_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(0);
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     addr106:
                  }
                  else
                  {
                     §§push(PlayfieldSwitchFieldObjectVo.STATE_BLOCKED);
                     if(_loc4_)
                     {
                     }
                     addr109:
                     §§push(_loc2_);
                  }
                  §§goto(addr124);
               }
               addr110:
               if(§§pop() === §§pop())
               {
                  addr111:
                  §§push(2);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     addr119:
                  }
               }
               else
               {
                  §§push(3);
               }
               §§goto(addr124);
            }
            §§push(_loc2_);
            if(_loc3_ || Boolean(_loc1_))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc4_ && _loc3_)
                  {
                  }
                  §§goto(addr124);
               }
               else
               {
                  §§goto(addr109);
                  §§push(PlayfieldSwitchFieldObjectVo.STATE_IN_PROGRESS);
               }
               §§goto(addr111);
            }
            §§goto(addr110);
         }
         §§push(1);
         if(_loc3_)
         {
            §§goto(addr106);
         }
         else
         {
            §§goto(addr119);
         }
         if(_loc1_ != null)
         {
            if(!(_loc4_ && _loc3_))
            {
               _currentIcon = _loc1_;
               if(!_loc4_)
               {
                  _iconContainer.addChild(_loc1_);
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               addr179:
               _isDirty = false;
            }
            addr166:
            _iconContainer.mouseEnabled = _currentIcon != null;
            if(!(_loc4_ && Boolean(_loc1_)))
            {
               §§goto(addr179);
            }
         }
         else
         {
            _currentIcon = null;
            if(!_loc4_)
            {
               §§goto(addr166);
            }
         }
      }
      
      private function prepIcons() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         loop0:
         do
         {
            if(this._iconDefault.numChildren)
            {
               continue;
            }
            if(_loc1_ || _loc2_)
            {
            }
            while(true)
            {
               if(!this._iconInProgress.numChildren)
               {
                  if(!_loc2_)
                  {
                     §§push(this._dataVo);
                     if(!_loc2_)
                     {
                        if(§§pop() != null)
                        {
                           if(_loc1_)
                           {
                              this._iconDefault.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"switchFrom_" + this._dataVo.currentPlayfieldId + "_to_" + this._dataVo.targetPlayfieldId,true));
                              if(!_loc2_)
                              {
                                 §§push(this._dataVo);
                              }
                              break loop0;
                           }
                        }
                     }
                     if(§§pop().currentPlayfieldId == HorizionSettingsVo.CITY_PLAYFIELD_ID)
                     {
                        if(!_loc2_)
                        {
                           break loop0;
                        }
                     }
                  }
                  §§goto(addr123);
               }
               this._iconInProgress.removeChildAt(0);
               if(!(_loc1_ || _loc1_))
               {
                  break loop0;
               }
            }
         }
         while(this._iconDefault.removeChildAt(0), _loc1_);
         
         this._iconInProgress.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"switchFrom_" + this._dataVo.currentPlayfieldId + "_to_" + this._dataVo.targetPlayfieldId + "_inProgress",true));
         addr123:
      }
   }
}

