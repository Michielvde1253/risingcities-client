package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import net.bigpoint.cityrama.model.field.vo.MysteryBuildingObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import net.bigpoint.field3d.vo.MatrixObject3dVo;
   
   public class EstablishedManagerMysteryBuilding extends EstablishedManagerDefault
   {
      private var _mysteryBuildingVo:MysteryBuildingObjectVo;
      
      public function EstablishedManagerMysteryBuilding()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
         }
      }
      
      override public function prepare(param1:MatrixObject3dVo = null, param2:DisplayObjectContainer = null, param3:* = null) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            super.prepare(param1,param2,param3);
            if(_loc5_ && Boolean(this))
            {
            }
            §§goto(addr39);
         }
         this._mysteryBuildingVo = param1 as MysteryBuildingObjectVo;
         addr39:
      }
      
      override protected function isDirty() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(_source is PreloadableDisplayObject);
            if(_loc2_ || _loc2_)
            {
               §§push(§§pop());
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        §§pop();
                        if(_loc2_ || _loc2_)
                        {
                           §§push((_source as PreloadableDisplayObject).loadComplete);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(!§§pop());
                              if(_loc1_)
                              {
                              }
                           }
                           addr174:
                           §§pop();
                           if(_loc2_ || Boolean(this))
                           {
                              addr184:
                              addr182:
                              §§push(this._mysteryBuildingVo.unwrapProgressIsRunning);
                              if(_loc1_)
                              {
                              }
                              if(§§pop())
                              {
                                 if(_loc2_)
                                 {
                                 }
                                 addr236:
                                 _dirty = true;
                              }
                           }
                           §§goto(addr239);
                        }
                        addr217:
                        _currentSource = _source.presentation.getChildAt(1);
                        if(_loc2_)
                        {
                           _dimensionRect = _source.presentation.getChildAt(1).getBounds(_source.presentation);
                           if(_loc1_)
                           {
                           }
                           §§goto(addr239);
                        }
                        §§goto(addr236);
                     }
                     addr140:
                     §§pop();
                     if(!_loc1_)
                     {
                        §§push(this._mysteryBuildingVo);
                        if(_loc2_)
                        {
                           §§push(§§pop());
                           if(§§pop())
                           {
                              §§pop();
                              if(_loc2_)
                              {
                                 §§push(this._mysteryBuildingVo);
                                 if(_loc1_ && _loc2_)
                                 {
                                 }
                                 §§goto(addr184);
                              }
                              addr239:
                              return;
                           }
                           addr166:
                           §§push(§§pop());
                           if(_loc2_)
                           {
                              addr170:
                              §§push(§§pop());
                           }
                           §§goto(addr174);
                        }
                        §§push(§§pop().isHarvestReady);
                        if(_loc2_)
                        {
                           §§goto(addr166);
                           §§push(§§pop());
                        }
                        §§goto(addr184);
                     }
                     §§goto(addr217);
                  }
                  if(§§pop())
                  {
                     if(!(_loc1_ && _loc2_))
                     {
                        (_source as PreloadableDisplayObject).addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,handlePreloadComplete);
                        if(!(_loc2_ || _loc1_))
                        {
                           §§goto(addr182);
                        }
                     }
                     return;
                  }
                  §§push(this._mysteryBuildingVo);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(§§pop() == null);
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(!§§pop());
                        if(!_loc1_)
                        {
                           §§push(§§pop());
                           if(_loc2_)
                           {
                              if(§§pop())
                              {
                                 if(_loc2_ || _loc1_)
                                 {
                                    §§pop();
                                    if(_loc2_)
                                    {
                                       §§push(this._mysteryBuildingVo);
                                       if(_loc2_)
                                       {
                                       }
                                       §§goto(addr184);
                                    }
                                 }
                                 §§goto(addr170);
                              }
                              addr134:
                              §§push(§§pop());
                              if(_loc2_)
                              {
                              }
                           }
                           if(!§§pop())
                           {
                              if(_loc2_)
                              {
                              }
                              §§goto(addr170);
                           }
                        }
                        §§goto(addr140);
                     }
                     §§goto(addr174);
                  }
                  §§push(!§§pop().useConstructionAsset);
                  if(!_loc1_)
                  {
                     §§goto(addr134);
                  }
                  §§goto(addr184);
               }
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§goto(addr174);
                  }
               }
               §§goto(addr184);
            }
            §§push(!§§pop());
            if(_loc1_)
            {
            }
            §§goto(addr184);
         }
         (_source.presentation as MovieClip).gotoAndStop(this._mysteryBuildingVo.mysteryResultFieldItemSize);
         if(!(_loc1_ && _loc1_))
         {
            §§goto(addr217);
         }
         §§goto(addr174);
      }
   }
}

