package net.bigpoint.cityrama.view.field.ground.ui.components
{
   import as3isolib.enum.IsoOrientation;
   import as3isolib.graphics.BitmapFill;
   import as3isolib.graphics.Stroke;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Matrix;
   import net.bigpoint.cityrama.model.field.ground.vo.PlaneObjectVo;
   import net.bigpoint.cityrama.model.field.interfaces.IPlaneObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.InteractiveObjectEvent;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableImage;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers.InformationFloaterManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInformationFloat;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInformationFloaterManager;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IInteraction;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPlaneObject;
   import net.bigpoint.field3d.objects.RectMatrixObject3d;
   
   public class PlaneObject extends RectMatrixObject3d implements IPlaneObject, IInteraction, IInformationFloat
   {
      public static const UPDATE_PRESENTATION:String = "UPDATE_PRESENTATION";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         UPDATE_PRESENTATION = "UPDATE_PRESENTATION";
      }
      
      private var _standardFill:BitmapFill;
      
      protected var _informationFloaterManager:IInformationFloaterManager;
      
      public function PlaneObject(param1:DisplayObject, param2:PlaneObjectVo)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
            if(!_loc3_)
            {
               this.stroke = new Stroke(0,0,0);
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr87);
            }
            this.planeObjectVo.addEventListener(PlaneObjectVo.DATA_CHANGED,this.onDataChanged);
            §§goto(addr53);
         }
         this.planeObjectVo = param2;
         if(!(_loc3_ && _loc3_))
         {
            addr53:
            if(_loc4_)
            {
               this.container.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseRollOver);
               if(_loc4_ || Boolean(param1))
               {
               }
               §§goto(addr87);
            }
            this.prepareInformationFloaterManager();
            if(_loc3_)
            {
            }
            §§goto(addr87);
         }
         addr87:
         this.setStandardFill();
      }
      
      public function validateData() : void
      {
      }
      
      public function onDataChanged(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(param1.type != PlaneObjectVo.DATA_CHANGED)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            this.redraw();
            return;
         }
         throw new IllegalOperationError("DONT CALL THIS FUNCTION DIRECTLY!!!!");
      }
      
      public function redraw() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:DisplayObject = null;
         if(_loc4_ || _loc3_)
         {
            if(!(presentation is PreloadableImage))
            {
               _loc1_ = presentation;
            }
            §§goto(addr52);
         }
         _loc1_ = (presentation as PreloadableImage).presentation;
         if(_loc4_)
         {
            if(!(presentation as PreloadableImage).loadComplete)
            {
               if(!_loc5_)
               {
                  presentation.addEventListener(PreloadableImage.PRELOADING_COMPLETE,this.autoredraw);
               }
            }
         }
         addr52:
         var _loc2_:BitmapData = new BitmapData(_loc1_.width,_loc1_.height,true,16777215);
         if(!(_loc5_ && _loc3_))
         {
            _loc2_.lock();
         }
         §§push(this.width * this.planeObjectVo.matrix3dCoordinates.width);
         if(!_loc5_)
         {
            §§push(§§pop() / _loc2_.width);
            if(_loc4_)
            {
               §§push(§§pop());
            }
         }
         var _loc3_:* = §§pop();
         if(_loc4_ || _loc3_)
         {
            _loc2_.draw(_loc1_,new Matrix());
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               _loc2_.unlock();
               if(_loc4_ || Boolean(_loc1_))
               {
                  this.fill = new BitmapFill(_loc2_,IsoOrientation.XY,new Matrix(_loc3_,0,0,_loc3_),null,false,true);
                  if(_loc5_)
                  {
                  }
               }
            }
            this.render();
         }
      }
      
      private function autoredraw(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.redraw();
         }
      }
      
      public function get planeObjectVo() : PlaneObjectVo
      {
         return _data as PlaneObjectVo;
      }
      
      public function get objectVo() : IPlaneObjectVo
      {
         return _data as IPlaneObjectVo;
      }
      
      public function set planeObjectVo(param1:PlaneObjectVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            _data = param1;
            if(!(_loc2_ && _loc2_))
            {
               this.setSize(this.planeObjectVo.matrix3dCoordinates.width * this.planeObjectVo.tilesize,this.planeObjectVo.matrix3dCoordinates.height * this.planeObjectVo.tilesize,0);
               if(_loc2_ && _loc3_)
               {
               }
               addr83:
               this.y = this.planeObjectVo.matrix3dCoordinates.y * this.planeObjectVo.tilesize;
            }
            §§goto(addr93);
         }
         this.x = this.planeObjectVo.matrix3dCoordinates.x * this.planeObjectVo.tilesize;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr83);
         }
         addr93:
      }
      
      private function onMouseMove(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.container.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
         }
      }
      
      private function onMouseRollOver(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!this.planeObjectVo.userInteractionLocked)
            {
               if(_loc3_)
               {
                  this.container.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseRollOver);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this.container.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
                     if(!_loc2_)
                     {
                        this.container.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
                        if(!_loc2_)
                        {
                           this.container.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseRollOut);
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr100:
                  dispatchEvent(new InteractiveObjectEvent(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOVER,this));
               }
               this.container.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
               if(_loc3_)
               {
               }
               §§goto(addr100);
            }
            §§goto(addr107);
         }
         this.container.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         if(!(_loc2_ && Boolean(param1)))
         {
            §§goto(addr100);
         }
         addr107:
      }
      
      private function onMouseRollOut(param1:Event = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.container.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseRollOver);
            if(_loc2_ || _loc2_)
            {
               this.container.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
               if(_loc2_ || Boolean(this))
               {
               }
               addr80:
               dispatchEvent(new InteractiveObjectEvent(InteractiveObjectEvent.ON_INTERACTIVE_ROLLOUT,this));
            }
            this.container.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
            if(!(_loc3_ && Boolean(param1)))
            {
               this.container.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseRollOut);
               if(_loc3_)
               {
               }
            }
            §§goto(addr80);
         }
      }
      
      private function onMouseUp(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.container.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         }
      }
      
      private function onMouseDown(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.container.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
         }
      }
      
      private function onMouseClick(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(!this.planeObjectVo.userInteractionLocked)
            {
               if(_loc3_ || _loc3_)
               {
                  dispatchEvent(new InteractiveObjectEvent(InteractiveObjectEvent.ON_INTERACTIVE_CLICK,this));
               }
            }
         }
      }
      
      public function restEventListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this.onMouseRollOut();
         }
      }
      
      public function prepareHighlightManager() : void
      {
      }
      
      public function invalidateHighlightManager(param1:String, param2:Boolean = true) : void
      {
      }
      
      public function get standardFill() : BitmapFill
      {
         return this._standardFill;
      }
      
      private function setStandardFill() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:DisplayObject = null;
         if(_loc5_)
         {
            if(!(presentation is PreloadableImage))
            {
               _loc1_ = presentation;
            }
            var _loc2_:BitmapData = new BitmapData(_loc1_.width,_loc1_.height,true,16777215);
            §§goto(addr53);
         }
         _loc1_ = (presentation as PreloadableImage).presentation;
         if(_loc5_ || _loc3_)
         {
            if(!(presentation as PreloadableImage).loadComplete)
            {
               if(_loc5_)
               {
                  presentation.addEventListener(PreloadableImage.PRELOADING_COMPLETE,this.autoStandardFill);
               }
            }
         }
         addr53:
         if(_loc5_)
         {
            _loc2_.lock();
         }
         §§push(this.width * this.planeObjectVo.matrix3dCoordinates.width);
         if(!(_loc4_ && Boolean(_loc1_)))
         {
            §§push(§§pop() / _loc2_.width);
            if(!_loc4_)
            {
               §§push(§§pop());
            }
         }
         var _loc3_:* = §§pop();
         if(_loc5_)
         {
            _loc2_.draw(_loc1_,new Matrix());
            if(_loc5_ || Boolean(_loc1_))
            {
            }
            §§goto(addr125);
         }
         _loc2_.unlock();
         if(_loc5_ || Boolean(_loc2_))
         {
            §§goto(addr125);
         }
         addr125:
         this._standardFill = new BitmapFill(_loc2_,IsoOrientation.XY,new Matrix(_loc3_,0,0,_loc3_),null,false,true);
      }
      
      private function autoStandardFill(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.setStandardFill();
         }
      }
      
      public function prepareInformationFloaterManager() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._informationFloaterManager);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr58:
               §§push(this._informationFloaterManager);
            }
            §§pop().prepareInformationFloaterManager(this.planeObjectVo,null);
            §§goto(addr64);
         }
         this._informationFloaterManager = new InformationFloaterManager();
         if(_loc1_)
         {
            §§goto(addr58);
         }
         addr64:
      }
      
      public function invalidateInformationFloaterManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._informationFloaterManager.invalidateInformationFloaterManager(param1);
         }
      }
   }
}

