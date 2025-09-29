package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.MysteryBuildingObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IBuildUpManager;
   import net.bigpoint.util.RenderHelper;
   
   public class BuildUpManagerMysteryBuilding implements IBuildUpManager
   {
      private var _data:BillboardObjectVo;
      
      private var _target:DisplayObjectContainer;
      
      private var _source:*;
      
      private var _currentSource:DisplayObjectContainer;
      
      private var _dirty:Boolean;
      
      private var _dimensionRect:Rectangle;
      
      public function BuildUpManagerMysteryBuilding()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super();
         }
      }
      
      public function prepare(param1:BillboardObjectVo = null, param2:DisplayObjectContainer = null, param3:DisplayObjectContainer = null) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            this._data = param1;
            if(_loc5_ || Boolean(param2))
            {
               this._target = param2;
               if(_loc5_)
               {
               }
               §§goto(addr55);
            }
            this._source = param3;
            if(_loc5_ || Boolean(param3))
            {
            }
            §§goto(addr55);
         }
         this.invalidate();
         addr55:
         this._data.addEventListener(MysteryBuildingObjectVo.EVENT_CONSTRUCTION_TERM_CHANGED,this.onTermChanged);
         if(_loc5_ || Boolean(param2))
         {
         }
      }
      
      private function onTermChanged(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            param1.stopPropagation();
            if(!(_loc3_ && Boolean(param1)))
            {
               if(!this._data.isInBaseMode)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     this.dirtyCheck();
                  }
               }
            }
         }
      }
      
      private function handlePreloadComplete(param1:*) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && param1))
         {
            (this._source as PreloadableDisplayObject).removeEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr45);
         }
         this.invalidate();
         addr45:
      }
      
      public function invalidate(param1:String = "", param2:Boolean = true) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            this.nullcheck("BuildUpManagerDefault, prepare before invalidate!");
            if(!_loc4_)
            {
               (this._data as MysteryBuildingObjectVo).startConstructionTime();
               if(_loc3_ || param2)
               {
               }
               §§goto(addr41);
            }
         }
         this.dirtyCheck();
         addr41:
      }
      
      private function dirtyCheck() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.isDirty();
            if(_loc2_ || _loc2_)
            {
               if(this._dirty)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            this.redraw();
         }
      }
      
      private function isDirty() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._source is PreloadableDisplayObject);
            if(_loc2_ || _loc1_)
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§pop();
                        if(_loc2_)
                        {
                           §§push((this._source as PreloadableDisplayObject).loadComplete);
                           if(!(_loc1_ && Boolean(this)))
                           {
                              §§push(!§§pop());
                              if(_loc1_ && _loc2_)
                              {
                              }
                           }
                        }
                        §§goto(addr219);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        (this._source as PreloadableDisplayObject).addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
                        if(_loc2_)
                        {
                           return;
                        }
                     }
                     else
                     {
                        addr167:
                        (this._source.presentation as MovieClip).gotoAndStop(this.targetFrame);
                        if(_loc1_ && _loc2_)
                        {
                        }
                        this._currentSource = this._source.presentation.getChildAt(1);
                        if(!(_loc1_ && Boolean(this)))
                        {
                           addr216:
                           this._dirty = true;
                        }
                     }
                  }
                  else
                  {
                     §§push(this._data);
                     if(_loc2_)
                     {
                        §§push(§§pop().useConstructionAsset);
                        if(_loc2_ || _loc1_)
                        {
                           addr164:
                           §§push(§§pop());
                           if(!_loc1_)
                           {
                              §§push(§§pop());
                              if(_loc2_)
                              {
                              }
                              addr140:
                              if(§§pop())
                              {
                                 if(_loc2_ || _loc1_)
                                 {
                                    §§pop();
                                    if(!_loc1_)
                                    {
                                       addr153:
                                       §§push((this._data as MysteryBuildingObjectVo).unwrapProgressIsRunning);
                                       if(_loc2_ || _loc2_)
                                       {
                                          addr163:
                                          §§push(!§§pop());
                                       }
                                    }
                                 }
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc2_)
                              {
                                 §§goto(addr167);
                              }
                              §§goto(addr216);
                           }
                        }
                        addr131:
                        §§push(!§§pop());
                        if(!(_loc1_ && Boolean(this)))
                        {
                           addr139:
                           §§goto(addr140);
                           §§push(§§pop());
                        }
                        §§goto(addr163);
                     }
                     addr128:
                     §§push(§§pop().isHarvestReady);
                     if(!_loc1_)
                     {
                        §§goto(addr131);
                     }
                     §§goto(addr163);
                  }
                  §§goto(addr219);
               }
               if(§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr164);
               }
               §§goto(addr139);
            }
            §§pop();
            if(!(_loc1_ && _loc2_))
            {
               §§push(this._data);
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr128);
               }
            }
            §§goto(addr153);
         }
         this._dimensionRect = this._source.presentation.getChildAt(1).getBounds(this._source.presentation);
         if(_loc2_)
         {
            §§goto(addr167);
         }
         addr219:
      }
      
      private function get targetFrame() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._data);
            if(_loc1_)
            {
               §§push((§§pop() as MysteryBuildingObjectVo).constructionTerm);
               if(_loc1_ || _loc1_)
               {
                  if(§§pop() == 0)
                  {
                     if(_loc1_ || Boolean(this))
                     {
                        return 1;
                     }
                  }
               }
               §§goto(addr52);
            }
            addr49:
            addr52:
            return §§pop();
            §§push((§§pop() as MysteryBuildingObjectVo).constructionTerm);
         }
         §§goto(addr49);
         §§push(this._data);
      }
      
      private function redraw() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         do
         {
            if(this._target.numChildren > 0)
            {
               continue;
            }
            if(_loc1_)
            {
               if(this._dimensionRect == null)
               {
                  if(_loc1_ || _loc1_)
                  {
                     this._dimensionRect = new Rectangle();
                     if(!_loc2_)
                     {
                        break;
                     }
                     addr87:
                     (this._target as SmartObjectContainer).invalidate();
                     if(!(_loc2_ && _loc2_))
                     {
                        addr99:
                        this._dirty = false;
                     }
                  }
                  §§goto(addr102);
               }
               break;
            }
            if(this._target is SmartObjectContainer)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr87);
               }
            }
            §§goto(addr99);
         }
         while(this._target.removeChildAt(0), _loc1_ || Boolean(this));
         
         this._target.addChild(RenderHelper.getRendered(this._currentSource,this._dimensionRect));
         if(_loc1_)
         {
            §§goto(addr68);
         }
         addr102:
      }
      
      private function nullcheck(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            §§push(this._data == null);
            if(!(_loc2_ && _loc3_))
            {
               if(!§§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§pop();
                     §§goto(addr69);
                  }
               }
            }
            if(§§pop())
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            addr69:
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

