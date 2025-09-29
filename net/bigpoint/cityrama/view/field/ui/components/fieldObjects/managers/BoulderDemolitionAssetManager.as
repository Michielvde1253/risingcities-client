package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.vo.BoulderObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBoulderDemolitionAssetManager;
   import net.bigpoint.util.RenderHelper;
   
   public class BoulderDemolitionAssetManager implements IBoulderDemolitionAssetManager
   {
      private var _data:BoulderObjectVo;
      
      private var _target:DisplayObjectContainer;
      
      private var _source:*;
      
      private var _currentAsset:DisplayObjectContainer;
      
      private var _dimensionRect:Rectangle;
      
      private var _assetsLoaded:Boolean;
      
      private var _currentlyInDemolition:Boolean;
      
      public function BoulderDemolitionAssetManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      public function prepare(param1:BoulderObjectVo = null, param2:DisplayObjectContainer = null, param3:* = null) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(this))
         {
            this._data = param1;
            if(_loc4_)
            {
            }
            §§goto(addr42);
         }
         this._target = param2;
         if(_loc4_ || Boolean(this))
         {
            addr42:
            this._source = param3;
            if(_loc4_)
            {
               addr47:
               this.loadAsset();
            }
            return;
         }
         §§goto(addr47);
      }
      
      public function invalidate() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.nullcheck("BoulderDemolitionAssetManager, prepare before invalidate!");
            if(_loc2_ || _loc2_)
            {
               if(this._data.isInDemolitionMode != this._currentlyInDemolition)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            this.chooseAsset();
         }
      }
      
      private function loadAsset() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._source is PreloadableDisplayObject);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr71);
            }
            §§pop();
            if(!(_loc1_ && _loc1_))
            {
               §§push((this._source as PreloadableDisplayObject).loadComplete);
               if(_loc2_ || Boolean(this))
               {
                  §§push(!§§pop());
               }
            }
            §§goto(addr71);
         }
         (this._source as PreloadableDisplayObject).addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
         if(_loc2_)
         {
            §§goto(addr85);
         }
         else
         {
            §§goto(addr91);
         }
      }
      
      private function chooseAsset() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._assetsLoaded);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  addr28:
                  if(_loc1_)
                  {
                     §§push(this._data.isInDemolitionMode);
                  }
                  (this._source.presentation as MovieClip).gotoAndStop("demolition_2_" + this._data.configPlayfieldItemVo.gfxId);
                  if(_loc1_)
                  {
                     this._currentlyInDemolition = true;
                     if(_loc1_ || Boolean(this))
                     {
                     }
                  }
                  this.setAsset();
               }
               §§goto(addr115);
            }
            if(§§pop())
            {
               if(_loc1_)
               {
                  §§goto(addr28);
               }
               §§goto(addr115);
            }
            else
            {
               (this._source.presentation as MovieClip).gotoAndStop("id" + this._data.configPlayfieldItemVo.gfxId);
               if(_loc1_)
               {
                  this._currentlyInDemolition = false;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            §§goto(addr28);
         }
         this._currentAsset = this._source.presentation.getChildAt(1);
         if(!_loc2_)
         {
            addr100:
            this._dimensionRect = this._source.presentation.getChildAt(1).getBounds(this._source.presentation);
            if(_loc1_)
            {
            }
            §§goto(addr115);
         }
         addr115:
      }
      
      private function setAsset() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         do
         {
            if(this._target.numChildren <= 0)
            {
               if(_loc1_ || _loc2_)
               {
                  this._target.addChild(RenderHelper.getRendered(this._currentAsset,this._dimensionRect));
                  if(!(_loc2_ && _loc2_))
                  {
                     if(this._target is SmartObjectContainer)
                     {
                        if(_loc1_ || _loc2_)
                        {
                           break;
                        }
                     }
                  }
               }
               §§goto(addr85);
            }
            this._target.removeChildAt(0);
         }
         while(_loc1_ || _loc1_);
         
         (this._target as SmartObjectContainer).invalidate();
         addr85:
      }
      
      private function handlePreloadComplete(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            (this._source as PreloadableDisplayObject).removeEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr40);
         }
         this.loadAsset();
         addr40:
      }
      
      private function nullcheck(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._data == null);
            if(_loc2_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(!_loc3_)
                  {
                     §§pop();
                     §§goto(addr47);
                  }
               }
            }
            if(§§pop())
            {
               if(!_loc3_)
               {
                  addr47:
                  if(_loc2_)
                  {
                     §§push(this._target == null);
                  }
                  throw new RamaCityError(param1);
               }
            }
         }
      }
   }
}

