package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.MovieClip;
   import net.bigpoint.cityrama.model.field.vo.CitySquareFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   
   public class EstablishedManagerCitySquare extends EstablishedManagerDefault
   {
      public function EstablishedManagerCitySquare()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override protected function isDirty() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            §§push(_source is PreloadableDisplayObject);
            if(!_loc3_)
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                     addr209:
                     §§pop();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr230:
                        addr217:
                        addr219:
                        §§push(this.citySquareData.currentEventStage == 0);
                        if(_loc4_ || _loc2_)
                        {
                           addr229:
                           §§push(!§§pop());
                        }
                        if(!§§pop())
                        {
                           (_source.presentation as MovieClip).gotoAndStop(1);
                           if(_loc4_ || Boolean(this))
                           {
                              _currentSource = _source.presentation.getChildAt(1);
                              if(_loc4_)
                              {
                                 _dimensionRect = _source.presentation.getChildAt(1).getBounds(_source.presentation);
                                 if(_loc4_ || _loc2_)
                                 {
                                 }
                                 §§goto(addr335);
                              }
                           }
                        }
                        addr332:
                        _dirty = true;
                        §§goto(addr335);
                     }
                     try
                     {
                        addr231:
                        (_source.presentation as MovieClip).gotoAndStop("stage_" + this.citySquareData.currentEventStage);
                        if(_loc4_ || _loc2_)
                        {
                           _currentSource = _source.presentation.getChildAt(1);
                           if(_loc4_)
                           {
                              _dimensionRect = _source.presentation.getChildAt(1).getBounds(_source.presentation);
                              if(_loc4_)
                              {
                                 _dirty = true;
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr335);
                        }
                     }
                     catch(e:Error)
                     {
                        return;
                     }
                     §§goto(addr332);
                  }
                  addr58:
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        (_source as PreloadableDisplayObject).addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,handlePreloadComplete);
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr70);
                  }
                  §§push(this.citySquareData);
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(§§pop().useConstructionAsset);
                     if(_loc4_ || _loc1_)
                     {
                        §§goto(addr95);
                     }
                     addr168:
                     §§push(§§pop());
                     if(_loc3_ && _loc1_)
                     {
                     }
                     §§goto(addr201);
                  }
                  §§push(§§pop().currentEventState);
                  if(!_loc3_)
                  {
                     §§push(CitySquareFieldObjectVo.AVAILIBLE);
                     if(!_loc3_)
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc4_)
                        {
                           §§push(!§§pop());
                           if(!_loc3_)
                           {
                              §§push(§§pop());
                              if(_loc4_ || _loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                       §§pop();
                                       if(_loc4_ || _loc1_)
                                       {
                                       }
                                       §§goto(addr217);
                                    }
                                 }
                                 §§goto(addr168);
                              }
                           }
                           §§goto(addr229);
                        }
                        §§goto(addr230);
                     }
                     §§goto(addr189);
                  }
                  §§goto(addr141);
               }
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     §§pop();
                     if(_loc4_)
                     {
                        §§push(this.citySquareData);
                        if(!_loc3_)
                        {
                           §§goto(addr187);
                           §§push(§§pop().currentEventState);
                        }
                        §§goto(addr219);
                     }
                     §§goto(addr231);
                  }
                  §§goto(addr229);
               }
               §§goto(addr201);
            }
            §§pop();
            if(_loc4_ || _loc2_)
            {
               §§push((_source as PreloadableDisplayObject).loadComplete);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(!§§pop());
                  if(_loc4_ || _loc1_)
                  {
                     §§goto(addr58);
                  }
                  addr95:
                  if(!§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(this.citySquareData);
                        if(_loc3_)
                        {
                        }
                        addr138:
                        §§push(§§pop().currentEventState);
                        if(!_loc3_)
                        {
                           addr141:
                           §§push(CitySquareFieldObjectVo.EXPIRED);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(§§pop() == §§pop());
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§push(!§§pop());
                                 if(_loc4_)
                                 {
                                 }
                                 addr197:
                                 §§push(!§§pop());
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr230);
                              }
                              addr201:
                              if(§§pop())
                              {
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§goto(addr209);
                                 }
                                 §§goto(addr229);
                              }
                              §§goto(addr230);
                           }
                           addr189:
                           §§push(§§pop() == §§pop());
                           if(_loc4_ || _loc3_)
                           {
                              §§goto(addr197);
                           }
                           §§goto(addr209);
                        }
                        addr187:
                        §§goto(addr189);
                        §§push(CitySquareFieldObjectVo.NONE);
                     }
                  }
                  addr335:
                  return;
               }
               §§goto(addr209);
            }
            addr70:
            return;
         }
         §§push(this.citySquareData);
         if(_loc4_)
         {
            §§goto(addr138);
         }
         §§goto(addr230);
      }
      
      private function get citySquareData() : CitySquareFieldObjectVo
      {
         return _data as CitySquareFieldObjectVo;
      }
   }
}

