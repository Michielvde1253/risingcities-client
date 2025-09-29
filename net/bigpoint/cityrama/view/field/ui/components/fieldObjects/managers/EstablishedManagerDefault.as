package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ExpansionFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEstablishedManager;
   import net.bigpoint.field3d.vo.MatrixObject3dVo;
   import net.bigpoint.util.RenderHelper;
   
   public class EstablishedManagerDefault implements IEstablishedManager
   {
      protected var _data:MatrixObject3dVo;
      
      protected var _billboardData:BillboardObjectVo;
      
      protected var _target:DisplayObjectContainer;
      
      protected var _source:*;
      
      protected var _currentSource:DisplayObjectContainer;
      
      protected var _dirty:Boolean;
      
      protected var _dimensionRect:Rectangle;
      
      protected var _listenerAdded:Boolean;
      
      public function EstablishedManagerDefault()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      public function prepare(param1:MatrixObject3dVo = null, param2:DisplayObjectContainer = null, param3:* = null) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(this))
         {
            this._data = param1;
            if(!(_loc5_ && Boolean(param1)))
            {
               this._billboardData = param1 as BillboardObjectVo;
               if(_loc5_ && Boolean(param1))
               {
               }
               §§goto(addr71);
            }
         }
         this._target = param2;
         if(!(_loc5_ && Boolean(param2)))
         {
            this._source = param3;
            if(_loc4_)
            {
               §§goto(addr71);
            }
            §§goto(addr81);
         }
         addr71:
         this._listenerAdded = false;
         if(!(_loc5_ && Boolean(param1)))
         {
            addr81:
            this.invalidate();
         }
      }
      
      public function invalidate() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this.nullcheck("EstablishedManagerDefault, prepare before invalidate!");
            if(!(_loc2_ && _loc2_))
            {
               this.isDirty();
               if(_loc1_)
               {
                  if(this._dirty)
                  {
                     if(_loc1_)
                     {
                     }
                  }
               }
            }
            this.redraw();
         }
      }
      
      protected function handlePreloadComplete(param1:*) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            (this._source as PreloadableDisplayObject).removeEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr45);
         }
         this.invalidate();
         addr45:
      }
      
      protected function isDirty() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ExpansionFieldObjectVo = null;
         if(!_loc3_)
         {
            §§push(this._source is PreloadableDisplayObject);
            if(_loc2_)
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        if(_loc2_ || Boolean(this))
                        {
                           §§push((this._source as PreloadableDisplayObject).loadComplete);
                           if(_loc2_ || _loc3_)
                           {
                              §§push(!§§pop());
                              if(_loc2_ || _loc3_)
                              {
                              }
                           }
                           §§goto(addr328);
                        }
                        addr299:
                        this._dimensionRect = this._source.presentation.getChildAt(1).getBounds(this._source.presentation);
                        if(!_loc3_)
                        {
                           addr312:
                           this._dirty = true;
                           if(_loc2_ || _loc3_)
                           {
                           }
                           §§goto(addr329);
                        }
                        §§push(this._data);
                        if(!_loc3_)
                        {
                           addr328:
                           if(§§pop())
                           {
                              addr331:
                              _loc1_ = this._data as ExpansionFieldObjectVo;
                              addr329:
                              if(!_loc3_)
                              {
                                 if(_loc1_.config.gfxId > 1000)
                                 {
                                    if(!_loc3_)
                                    {
                                       (this._source.presentation as MovieClip).gotoAndStop("Expansion" + _loc1_.configPlayfieldItemVo.gfxId);
                                       if(_loc2_)
                                       {
                                       }
                                    }
                                    this._currentSource = this._source.presentation.getChildAt(1);
                                    if(_loc2_)
                                    {
                                       this._dimensionRect = this._source.presentation.getChildAt(1).getBounds(this._source.presentation);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                    this._dirty = true;
                                 }
                              }
                           }
                           return;
                           §§push(§§pop() is ExpansionFieldObjectVo);
                        }
                        §§goto(addr331);
                     }
                     §§goto(addr70);
                  }
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§push(this._listenerAdded);
                        if(_loc2_)
                        {
                           §§goto(addr70);
                        }
                        §§goto(addr103);
                     }
                     addr70:
                     if(!§§pop())
                     {
                        if(!_loc3_)
                        {
                           (this._source as PreloadableDisplayObject).addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.handlePreloadComplete);
                           if(_loc2_)
                           {
                              this._listenerAdded = true;
                              if(!_loc2_)
                              {
                                 addr92:
                                 §§push(this._billboardData);
                                 if(_loc2_)
                                 {
                                    §§push(§§pop() == null);
                                    if(_loc2_)
                                    {
                                       §§push(!§§pop());
                                       if(_loc2_)
                                       {
                                          addr103:
                                          §§push(§§pop());
                                          if(_loc2_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   §§pop();
                                                   if(_loc2_ || _loc3_)
                                                   {
                                                      §§push(this._billboardData);
                                                      if(!(_loc3_ && _loc3_))
                                                      {
                                                         §§push(§§pop().useConstructionAsset);
                                                         if(!(_loc3_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(!§§pop());
                                                            if(_loc3_)
                                                            {
                                                            }
                                                            addr277:
                                                            if(§§pop())
                                                            {
                                                               if(_loc2_ || Boolean(this))
                                                               {
                                                                  this._currentSource = this._source.presentation.getChildAt(1);
                                                                  if(!(_loc3_ && _loc3_))
                                                                  {
                                                                     §§goto(addr299);
                                                                  }
                                                                  §§goto(addr312);
                                                               }
                                                               §§goto(addr331);
                                                            }
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr299);
                                                }
                                                addr249:
                                                §§push(§§pop());
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   addr258:
                                                   §§push(§§pop());
                                                }
                                             }
                                             if(§§pop())
                                             {
                                                if(!(_loc3_ && Boolean(this)))
                                                {
                                                   (this._source.presentation as MovieClip).gotoAndStop(this._billboardData.currentLevel);
                                                   if(_loc2_)
                                                   {
                                                   }
                                                   §§goto(addr331);
                                                }
                                                addr195:
                                                this._dirty = true;
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                             addr200:
                                             §§push(this._source);
                                             if(this._source)
                                             {
                                                §§pop();
                                                if(_loc3_ && Boolean(_loc1_))
                                                {
                                                }
                                                §§goto(addr331);
                                             }
                                             addr224:
                                             §§push(§§pop());
                                             if(_loc3_)
                                             {
                                             }
                                             §§goto(addr277);
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc3_ && _loc3_)
                                             {
                                             }
                                          }
                                          §§goto(addr258);
                                       }
                                       addr239:
                                       §§pop();
                                       if(!_loc3_)
                                       {
                                          §§push((this._source as PreloadableDisplayObject).loadComplete);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr249);
                                          }
                                       }
                                       §§goto(addr331);
                                    }
                                    addr262:
                                    §§pop();
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr312);
                                 }
                                 addr215:
                                 §§push(!§§pop());
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§goto(addr224);
                                    §§push(§§pop());
                                 }
                                 §§goto(addr239);
                              }
                           }
                           §§push(this._target.numChildren == 0);
                           if(!_loc3_)
                           {
                              §§goto(addr277);
                           }
                           §§goto(addr328);
                        }
                        §§goto(addr215);
                        §§push(this._billboardData);
                     }
                     return;
                  }
                  §§goto(addr92);
               }
               addr259:
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     §§goto(addr262);
                  }
               }
               §§goto(addr277);
            }
            §§push(§§pop());
            if(_loc2_)
            {
               §§goto(addr103);
            }
            §§goto(addr259);
         }
         this._currentSource = this._source.presentation.getChildAt(1);
         if(_loc2_)
         {
            this._dimensionRect = this._source.presentation.getChildAt(1).getBounds(this._source.presentation);
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr195);
            }
            §§goto(addr200);
         }
         §§goto(addr299);
      }
      
      protected function redraw() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         do
         {
            if(this._target.numChildren <= 0)
            {
               if(_loc2_)
               {
                  break;
               }
               addr78:
               this._dirty = false;
               §§goto(addr81);
            }
            this._target.removeChildAt(0);
         }
         while(!_loc1_);
         
         this._target.addChild(RenderHelper.getRendered(this._currentSource,this._dimensionRect));
         if(_loc2_)
         {
            if(this._target is SmartObjectContainer)
            {
               if(_loc2_ || Boolean(this))
               {
                  (this._target as SmartObjectContainer).invalidate();
                  if(_loc1_ && Boolean(this))
                  {
                  }
               }
               addr81:
               return;
            }
         }
         §§goto(addr78);
      }
      
      private function nullcheck(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this._data == null);
            if(!(_loc2_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc3_)
                  {
                     §§pop();
                     §§goto(addr60);
                  }
               }
            }
            if(§§pop())
            {
               if(!_loc2_)
               {
                  addr60:
                  if(_loc3_)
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

