package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.vo.MysteryBuildingObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.event.ManagerEvent;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IFinishAnimationManager;
   
   public class FinishAnimationManager implements IFinishAnimationManager
   {
      protected var _mysteryBuildingObjectVo:MysteryBuildingObjectVo;
      
      private var _billboardContainer:SmartObjectContainer;
      
      private var _animContainer:Sprite;
      
      protected var _animationAsset:*;
      
      protected var _currentSource:MovieClip;
      
      protected var _animSource:Sprite;
      
      private var _isDirty:Boolean;
      
      protected var _dimensionRect:Rectangle;
      
      public function FinishAnimationManager()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      public function prepareFinishAnimationManager(param1:MysteryBuildingObjectVo, param2:SmartObjectContainer, param3:Sprite, param4:DisplayObject) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!_loc6_)
         {
            this._mysteryBuildingObjectVo = param1;
            if(_loc5_ || Boolean(this))
            {
               this._billboardContainer = param2;
               if(_loc5_ || Boolean(param3))
               {
                  this._animContainer = param3;
                  if(!_loc6_)
                  {
                     this._animationAsset = param4;
                     if(_loc6_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            this.invalidateFinishAnimationManager();
         }
      }
      
      public function invalidateFinishAnimationManager() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this.nullcheck("FinishAnimationManager, prepare before invalidate!");
            if(_loc2_ || Boolean(this))
            {
               this.isDirty();
               if(_loc1_ && _loc1_)
               {
               }
               §§goto(addr61);
            }
            if(this._isDirty)
            {
               if(_loc1_ && Boolean(this))
               {
               }
            }
            §§goto(addr61);
         }
         this.redraw();
         addr61:
      }
      
      protected function handlePreloadComplete(param1:*) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            (this._animationAsset as PreloadableDisplayObject).removeEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
            if(_loc3_)
            {
            }
            §§goto(addr28);
         }
         this.invalidateFinishAnimationManager();
         addr28:
      }
      
      protected function isDirty() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:String = null;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._animationAsset is PreloadableDisplayObject);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§pop();
                     if(!_loc2_)
                     {
                        §§push((this._animationAsset as PreloadableDisplayObject).loadComplete);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr137);
                  }
                  addr89:
                  if(§§pop())
                  {
                     if(!_loc2_)
                     {
                        addr92:
                        §§push("animation_");
                        if(_loc3_)
                        {
                           addr126:
                           §§push(this._mysteryBuildingObjectVo);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(§§pop().mysteryResultFieldItemSize);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§push(§§pop() + §§pop());
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop() + "_");
                                    if(_loc2_ && Boolean(_loc1_))
                                    {
                                    }
                                 }
                                 addr128:
                                 _loc1_ = §§pop();
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§goto(addr137);
                                 }
                                 §§goto(addr158);
                              }
                              addr127:
                              §§goto(addr128);
                              §§push(§§pop() + §§pop());
                           }
                           §§goto(addr127);
                           §§push(§§pop().mysteryResultFieldItemSize);
                        }
                        §§goto(addr126);
                        §§push(this._mysteryBuildingObjectVo);
                     }
                  }
                  §§goto(addr137);
               }
               §§goto(addr52);
            }
            §§push(!§§pop());
            if(!_loc2_)
            {
               addr52:
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     (this._animationAsset as PreloadableDisplayObject).addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        return;
                     }
                     §§goto(addr137);
                  }
                  else
                  {
                     §§goto(addr92);
                  }
                  §§goto(addr158);
               }
               else
               {
                  §§goto(addr89);
                  §§push(this._mysteryBuildingObjectVo.unwrapProgressIsRunning);
               }
               §§goto(addr137);
            }
            §§goto(addr89);
         }
         this._isDirty = true;
         addr137:
         (this._animationAsset.presentation as MovieClip).gotoAndStop(_loc1_);
         if(!(_loc2_ && _loc2_))
         {
            addr158:
            this._currentSource = this._animationAsset.presentation.getChildByName("anim");
            if(_loc2_ && _loc2_)
            {
            }
         }
      }
      
      private function redraw() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         while(this._animContainer.numChildren > 0)
         {
            this._animContainer.removeChildAt(0);
            if(!(_loc2_ || _loc2_))
            {
               break;
            }
         }
         var _loc1_:BitmapClip = this.addAnimation(new BitmapClip(this._currentSource,"finishAniamtion" + this._mysteryBuildingObjectVo.mysteryResultFieldItemSize,12));
         if(_loc2_ || Boolean(_loc1_))
         {
            this._animContainer.addChild(this._animSource);
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.play();
               if(_loc2_)
               {
                  §§push(this._billboardContainer);
                  if(!_loc3_)
                  {
                     if(§§pop() is SmartObjectContainer)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  addr98:
                  (§§pop() as SmartObjectContainer).invalidate();
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               this._isDirty = false;
            }
            §§goto(addr98);
            §§push(this._billboardContainer);
         }
      }
      
      protected function addAnimation(param1:BitmapClip) : BitmapClip
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._animSource = new Sprite();
            if(!_loc2_)
            {
               this._animSource.addChild(param1);
               if(_loc3_)
               {
                  param1.removeAfterPlay = true;
                  if(_loc3_)
                  {
                     param1.addEventListener(Event.REMOVED,this.onFinishAnimation);
                  }
               }
            }
         }
         return param1;
      }
      
      private function nullcheck(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._mysteryBuildingObjectVo == null);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               §§goto(addr44);
            }
            §§pop();
            if(_loc3_)
            {
            }
            §§goto(addr47);
         }
         addr44:
         if(§§pop())
         {
            if(!_loc3_)
            {
               addr47:
               throw new RamaCityError(param1);
            }
         }
         this._billboardContainer == null;
      }
      
      private function onFinishAnimation(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._billboardContainer.dispatchEvent(new ManagerEvent(ManagerEvent.FINISH_ANIMATION,null));
         }
      }
   }
}

