package net.bigpoint.cityrama.view.horizon
{
   import as3isolib.geom.IsoMath;
   import as3isolib.geom.Pt;
   import flash.display.Sprite;
   import flash.geom.Point;
   import mx.core.FlexGlobals;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.field.MatrixProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.FieldInfoLayerProxy;
   import net.bigpoint.cityrama.model.horizon.HorizonProxy;
   import net.bigpoint.cityrama.model.preloader.FilePreloadServiceProxy;
   import net.bigpoint.cityrama.view.application.ui.components.MainView;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.SkinnableContainer;
   
   public class HorizonLayerMediator extends Mediator
   {
      public static const NAME:String = "HorizonLayerMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         NAME = "HorizonLayerMediator";
      }
      
      private var _playfieldProxy:PlayfieldProxy;
      
      private var _matrixProxy:MatrixProxy;
      
      private var _filePreloadServiceProxy:FilePreloadServiceProxy;
      
      private var _horizonProxy:HorizonProxy;
      
      private var _fieldInfoLayerProxy:FieldInfoLayerProxy;
      
      private var _requestStarted:Boolean;
      
      private var _resizeHack:int;
      
      public function HorizonLayerMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            super(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         this._requestStarted = false;
         if(!_loc4_)
         {
            this._playfieldProxy = PlayfieldProxy(facade.retrieveProxy(PlayfieldProxy.NAME));
            if(_loc3_ || _loc3_)
            {
               this._matrixProxy = MatrixProxy(facade.retrieveProxy(MatrixProxy.NAME));
               if(_loc3_ || _loc3_)
               {
                  addr68:
                  this._filePreloadServiceProxy = facade.retrieveProxy(FilePreloadServiceProxy.NAME) as FilePreloadServiceProxy;
                  if(_loc3_ || Boolean(param2))
                  {
                     this._fieldInfoLayerProxy = facade.retrieveProxy(FieldInfoLayerProxy.NAME) as FieldInfoLayerProxy;
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        addr105:
                        this._horizonProxy = facade.retrieveProxy(HorizonProxy.NAME) as HorizonProxy;
                        if(!_loc4_)
                        {
                           addr115:
                           this._horizonProxy.loadResourceFile();
                           if(_loc4_ && Boolean(this))
                           {
                           }
                        }
                     }
                     §§goto(addr128);
                  }
                  this._resizeHack = 1;
                  addr128:
                  return;
               }
               §§goto(addr105);
            }
         }
         §§goto(addr115);
      }
      
      override public function onRegister() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc1_))
         {
            super.onRegister();
         }
         var _loc1_:Sprite = new Sprite();
         if(!_loc2_)
         {
            _loc1_.graphics.beginFill(7706950);
            if(!_loc2_)
            {
               _loc1_.graphics.drawRect(0,0,this.mainPresentation.width,this.mainPresentation.height);
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.graphics.endFill();
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr76);
            }
         }
         this.horizonPresentation.addChild(_loc1_);
         addr76:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.FIELD_ZOOMED,ApplicationNotificationConstants.LAYOUT_NEW_DIMENSIONS,ApplicationNotificationConstants.HORIZON_MAPFACTORY_READY,ApplicationNotificationConstants.FIELD_GENERATED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:Sprite = null;
         var _loc3_:SkinnableContainer = null;
         var _loc4_:* = param1.getName();
         if(!(_loc5_ && Boolean(param1)))
         {
            §§push(ApplicationNotificationConstants.HORIZON_MAPFACTORY_READY);
            if(!(_loc5_ && Boolean(this)))
            {
               §§push(_loc4_);
               if(_loc6_ || Boolean(param1))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§push(0);
                        if(_loc5_)
                        {
                        }
                     }
                     else
                     {
                        addr221:
                        §§push(1);
                        if(!(_loc6_ || Boolean(param1)))
                        {
                           addr270:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.LAYOUT_NEW_DIMENSIONS);
                     if(!_loc5_)
                     {
                        §§push(_loc4_);
                        if(_loc6_ || Boolean(_loc2_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 §§goto(addr221);
                              }
                           }
                           else
                           {
                              §§push(ApplicationNotificationConstants.FIELD_ZOOMED);
                              if(_loc6_ || Boolean(_loc3_))
                              {
                              }
                              addr273:
                              §§push(_loc4_);
                           }
                           addr275:
                           §§push(3);
                           if(_loc6_)
                           {
                           }
                        }
                        addr247:
                        if(§§pop() === §§pop())
                        {
                           if(_loc6_ || Boolean(this))
                           {
                           }
                        }
                        else
                        {
                           §§goto(addr273);
                           §§push(ApplicationNotificationConstants.FIELD_GENERATED);
                        }
                        §§goto(addr275);
                     }
                  }
                  §§goto(addr283);
               }
               §§goto(addr274);
            }
            §§push(_loc4_);
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               §§goto(addr247);
            }
            addr274:
            if(§§pop() === §§pop())
            {
               §§goto(addr275);
            }
            else
            {
               §§push(4);
            }
            §§goto(addr283);
         }
         §§push(2);
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            §§goto(addr270);
         }
         addr283:
         switch(§§pop())
         {
            case 0:
               _loc2_ = param1.getBody() as Sprite;
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  this.horizonPresentation.addChild(_loc2_);
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     this.updateProxy();
                     if(_loc6_)
                     {
                        break;
                     }
                  }
                  addr70:
                  this._fieldInfoLayerProxy.isoView.panBy(this._resizeHack,this._resizeHack);
                  addr67:
                  addr69:
                  if(_loc6_ || Boolean(this))
                  {
                     §§push(this);
                     §§push(this._resizeHack % 4);
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        §§push(§§pop() + 1);
                     }
                     §§pop()._resizeHack = §§pop();
                     if(_loc6_ || Boolean(this))
                     {
                     }
                  }
                  addr104:
                  if(!this._horizonProxy.tiledMapReady)
                  {
                     if(_loc5_ && Boolean(_loc3_))
                     {
                     }
                  }
                  this.updateProxy(true);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     _loc3_ = this.mainPresentation as SkinnableContainer;
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        _loc3_.invalidateDisplayList();
                     }
                     addr155:
                     break;
                  }
                  addr159:
                  break;
               }
               return;
            case 1:
               §§push(this._fieldInfoLayerProxy);
               if(_loc6_ || Boolean(_loc2_))
               {
                  §§push(§§pop().isoView);
                  if(_loc6_)
                  {
                     if(§§pop())
                     {
                        if(_loc6_)
                        {
                           §§goto(addr67);
                        }
                        §§goto(addr104);
                     }
                     §§goto(addr155);
                  }
                  §§goto(addr70);
               }
               §§goto(addr69);
            case 2:
            case 3:
               this.updateProxy();
               §§goto(addr159);
         }
      }
      
      private function updateProxy(param1:Boolean = false) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:Point = IsoMath.isoToScreen(new Pt(0,0,0));
         var _loc3_:* = 1;
         if(!(_loc7_ && Boolean(_loc2_)))
         {
            §§push(this._fieldInfoLayerProxy);
            if(!_loc7_)
            {
               §§push(§§pop().isoView);
               if(!(_loc7_ && param1))
               {
                  if(§§pop() != null)
                  {
                     if(_loc6_)
                     {
                     }
                  }
                  addr65:
                  var _loc4_:* = 0;
                  var _loc5_:* = 0;
                  §§goto(addr63);
               }
               addr51:
               §§push(§§pop().currentZoom);
               if(_loc6_)
               {
                  §§push(§§pop());
                  if(!(_loc7_ && Boolean(_loc2_)))
                  {
                     _loc3_ = §§pop();
                     addr63:
                     if(!(_loc7_ && Boolean(_loc2_)))
                     {
                        if(this._fieldInfoLayerProxy.isoView != null)
                        {
                           if(_loc6_)
                           {
                              §§push(Math.round(-this._fieldInfoLayerProxy.isoView.currentX * _loc3_ + _loc2_.x + FlexGlobals.topLevelApplication.stage.stageWidth / 2));
                              if(!_loc7_)
                              {
                                 _loc4_ = §§pop();
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    §§push(Math.round(-this._fieldInfoLayerProxy.isoView.currentY * _loc3_ + _loc2_.y + FlexGlobals.topLevelApplication.stage.stageHeight / 2));
                                    if(_loc7_ && Boolean(this))
                                    {
                                    }
                                 }
                              }
                              _loc5_ = §§pop();
                              if(_loc7_)
                              {
                              }
                              addr163:
                              this._horizonProxy.updatePosition(Math.round(_loc4_),Math.round(_loc5_),_loc3_,param1);
                           }
                        }
                        else
                        {
                           §§push(-800);
                        }
                        _loc5_ = §§pop();
                        if(!_loc7_)
                        {
                           §§goto(addr163);
                        }
                     }
                     return;
                  }
               }
               §§goto(addr65);
            }
            addr50:
            §§goto(addr51);
            §§push(§§pop().isoView);
         }
         §§goto(addr50);
         §§push(this._fieldInfoLayerProxy);
      }
      
      private function get mainPresentation() : Sprite
      {
         return viewComponent as MainView;
      }
      
      private function get horizonPresentation() : Sprite
      {
         var _loc1_:MainView = viewComponent as MainView;
         return Sprite(_loc1_.backgroundLayer);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         while(this.horizonPresentation.numChildren)
         {
            this.horizonPresentation.removeChildAt(0);
            if(!(_loc1_ || Boolean(this)))
            {
               break;
            }
         }
      }
   }
}

