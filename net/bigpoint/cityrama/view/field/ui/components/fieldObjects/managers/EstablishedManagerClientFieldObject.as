package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import net.bigpoint.cityrama.model.field.vo.ClientFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import net.bigpoint.field3d.vo.MatrixObject3dVo;
   
   public class EstablishedManagerClientFieldObject extends EstablishedManagerDefault
   {
      private var _clientFieldObjectVo:ClientFieldObjectVo;
      
      public function EstablishedManagerClientFieldObject()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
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
            this._clientFieldObjectVo = param1 as ClientFieldObjectVo;
            if(_loc4_)
            {
               _data = param1;
               if(!(_loc5_ && Boolean(param1)))
               {
                  _target = param2;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  §§goto(addr68);
               }
            }
            _source = param3;
            if(_loc5_ && Boolean(param2))
            {
            }
            §§goto(addr68);
         }
         invalidate();
         addr68:
      }
      
      override protected function isDirty() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(_source == null)
            {
               if(!_loc2_)
               {
                  return;
               }
               addr130:
               redraw();
            }
            else
            {
               §§push(_source is PreloadableDisplayObject);
               if(_loc1_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        §§pop();
                        addr125:
                        if(_loc1_ || Boolean(this))
                        {
                           §§push((_source as PreloadableDisplayObject).loadComplete);
                           if(_loc1_)
                           {
                              §§push(!§§pop());
                           }
                        }
                        _dirty = true;
                        if(!_loc2_)
                        {
                           §§goto(addr130);
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     (_source as PreloadableDisplayObject).addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,handlePreloadComplete);
                     if(!(_loc1_ || _loc1_))
                     {
                        _currentSource = _source.presentation.getChildAt(1);
                        addr99:
                        if(!_loc2_)
                        {
                           _dimensionRect = _source.presentation.getChildAt(1).getBounds(_source.presentation);
                           if(_loc2_)
                           {
                           }
                           §§goto(addr130);
                        }
                     }
                  }
               }
               else
               {
                  (_source.presentation as MovieClip).gotoAndStop(this._clientFieldObjectVo.assetFrame);
                  if(_loc1_)
                  {
                     §§goto(addr99);
                  }
               }
               §§goto(addr125);
            }
            return;
         }
      }
   }
}

