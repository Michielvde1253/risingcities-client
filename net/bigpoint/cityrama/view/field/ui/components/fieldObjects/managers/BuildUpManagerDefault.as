package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.DisplayObjectContainer;
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.constants.ServerRestrictionConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManager;
   import net.bigpoint.util.RenderHelper;
   
   public class BuildUpManagerDefault implements IBuildUpManager
   {
      private var _data:BillboardObjectVo;
      
      private var _target:DisplayObjectContainer;
      
      private var _source:*;
      
      private var _currentSource:DisplayObjectContainer;
      
      private var _dirty:Boolean;
      
      private var _dimensionRect:Rectangle;
      
      public function BuildUpManagerDefault()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
      
      public function prepare(param1:BillboardObjectVo = null, param2:DisplayObjectContainer = null, param3:DisplayObjectContainer = null) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(param1))
         {
            this._data = param1;
            if(_loc4_)
            {
               this._target = param2;
               if(_loc5_)
               {
               }
            }
            §§goto(addr49);
         }
         this._source = param3;
         if(!(_loc5_ && Boolean(param2)))
         {
            this.invalidate();
         }
         addr49:
      }
      
      private function handlePreloadComplete(param1:*) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            (this._source as PreloadableDisplayObject).removeEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
            if(_loc2_)
            {
            }
            §§goto(addr28);
         }
         this.invalidate();
         addr28:
      }
      
      public function invalidate(param1:String = "", param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            this.nullcheck("BuildUpManagerDefault, prepare before invalidate!");
            if(!_loc4_)
            {
               this.isDirty();
               if(_loc3_ || param2)
               {
                  if(this._dirty)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr48);
         }
         this.redraw();
         addr48:
      }
      
      private function isDirty() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._source is PreloadableDisplayObject);
            if(!_loc1_)
            {
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     §§pop();
                     if(_loc2_ || Boolean(this))
                     {
                        §§push((this._source as PreloadableDisplayObject).loadComplete);
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(!§§pop());
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                     }
                     §§goto(addr149);
                  }
               }
               if(§§pop())
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr88:
               §§push(this._data.useConstructionAsset);
            }
            if(§§pop())
            {
               if(_loc2_ || _loc1_)
               {
                  this._source.presentation.gotoAndStop(this.targetFrame);
                  if(!_loc1_)
                  {
                     this._dimensionRect = this._source.presentation.getChildAt(1).getBounds(this._source.presentation);
                     if(_loc2_ || _loc1_)
                     {
                     }
                  }
                  addr146:
                  this._dirty = true;
               }
               this._currentSource = this._source.presentation.getChildAt(1);
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr146);
               }
            }
            addr149:
            return;
         }
         (this._source as PreloadableDisplayObject).addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
         if(!_loc1_)
         {
            return;
         }
         §§goto(addr88);
      }
      
      private function get targetFrame() : String
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._data.configPlayfieldItemVo.tags;
         while(true)
         {
            if(!(§§hasnext(_loc3_,_loc2_)))
            {
               §§push("cs_");
               if(_loc4_)
               {
                  §§push(this._data);
                  if(!_loc5_)
                  {
                     §§push(§§pop() + §§pop().currentBuildAsset);
                     if(!_loc5_)
                     {
                        §§push("_");
                        if(_loc4_ || _loc3_)
                        {
                           addr314:
                           §§push(§§pop() + §§pop());
                           if(!_loc5_)
                           {
                              §§push(this._data);
                              if(!_loc5_)
                              {
                                 §§push(§§pop() + §§pop().configPlayfieldItemVo.sizeX);
                                 if(_loc4_ || _loc3_)
                                 {
                                    §§push("_");
                                 }
                              }
                           }
                           §§push(this._data);
                        }
                        §§push(§§pop() + §§pop());
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           §§goto(addr314);
                        }
                     }
                  }
                  §§push(§§pop() + §§pop().configPlayfieldItemVo.sizeY);
               }
               return §§pop();
            }
         }
         §§push("cs_COAST_");
         if(_loc4_ || Boolean(_loc1_))
         {
            §§goto(addr200);
         }
         §§goto(addr252);
      }
      
      private function redraw() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         do
         {
            if(this._target.numChildren <= 0)
            {
               if(_loc1_)
               {
                  if(this._dimensionRect == null)
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        this._dimensionRect = new Rectangle();
                        if(_loc1_ || _loc2_)
                        {
                        }
                     }
                     break;
                  }
                  this._target.addChild(RenderHelper.getRendered(this._currentSource,this._dimensionRect));
                  if(_loc1_)
                  {
                     if(this._target is SmartObjectContainer)
                     {
                        if(_loc2_)
                        {
                        }
                        break;
                     }
                     addr89:
                     this._dirty = false;
                     break;
                  }
               }
               (this._target as SmartObjectContainer).invalidate();
               if(!_loc2_)
               {
                  §§goto(addr89);
               }
               break;
            }
            this._target.removeChildAt(0);
         }
         while(_loc1_);
         
      }
      
      private function nullcheck(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this._data == null);
            if(_loc3_ || Boolean(param1))
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     §§pop();
                     §§goto(addr64);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            addr64:
            if(!_loc2_)
            {
               §§push(this._target == null);
            }
            return;
         }
         throw new RamaCityError(param1);
      }
   }
}

