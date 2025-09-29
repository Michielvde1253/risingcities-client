package net.bigpoint.cityrama.view.dropIcons
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.FieldInfoLayerProxy;
   import net.bigpoint.cityrama.model.preloader.FileRuntimeLoadDynamicServiceProxy;
   import net.bigpoint.cityrama.view.field.FieldViewPortMediator;
   import net.bigpoint.cityrama.view.field.ViewForegroundMediator;
   import net.bigpoint.cityrama.view.field.strategys.DropIcon2DAnimationStrategyHQ;
   import net.bigpoint.cityrama.view.field.strategys.IDropIconAnimationStrategy;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.core.SpriteVisualElement;
   
   public class DropIconsMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "DropIconsMediator";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "DropIconsMediator";
      }
      
      private var _fileRuntimeLoadServiceProxy:FileRuntimeLoadDynamicServiceProxy;
      
      private var _loadTaskTriggered:Boolean;
      
      private var _preloadDoneNotification:String;
      
      private var _dropIconQueue:Vector.<DropIconVO>;
      
      private var _animationStrategy:IDropIconAnimationStrategy;
      
      private var _fieldViewPortMediator:FieldViewPortMediator;
      
      public function DropIconsMediator(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            super(param1,param2);
            if(!_loc4_)
            {
               this._dropIconQueue = new Vector.<DropIconVO>();
               if(!_loc4_)
               {
                  this._fileRuntimeLoadServiceProxy = facade.retrieveProxy(FileRuntimeLoadDynamicServiceProxy.NAME) as FileRuntimeLoadDynamicServiceProxy;
                  if(_loc3_)
                  {
                     this._animationStrategy = new DropIcon2DAnimationStrategyHQ();
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr82);
            }
            §§goto(addr80);
         }
         this._animationStrategy.prepare(facade);
         if(_loc3_)
         {
            this._fieldViewPortMediator = facade.retrieveMediator(FieldViewPortMediator.NAME) as FieldViewPortMediator;
            if(!_loc4_)
            {
               addr80:
               this.assetsAvailable();
               §§goto(addr82);
            }
         }
         addr82:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.POPUP_REMOVE,ApplicationNotificationConstants.POPUP_CREATE,ApplicationNotificationConstants.DROPICON_HANDLE_ISO_DROP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = param1.getName();
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§push(ApplicationNotificationConstants.POPUP_REMOVE);
            if(!_loc3_)
            {
               §§push(_loc2_);
               if(_loc4_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        §§push(0);
                        if(!(_loc4_ || Boolean(_loc2_)))
                        {
                           addr118:
                        }
                     }
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.POPUP_CREATE);
                     if(!_loc3_)
                     {
                        §§push(_loc2_);
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                        addr114:
                        if(§§pop() === §§pop())
                        {
                           addr115:
                           §§push(2);
                           if(_loc4_)
                           {
                              §§goto(addr118);
                           }
                        }
                        else
                        {
                           §§push(3);
                        }
                     }
                  }
                  §§goto(addr123);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
                  §§goto(addr123);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.DROPICON_HANDLE_ISO_DROP);
               }
               §§goto(addr115);
            }
            §§goto(addr114);
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc3_ && Boolean(_loc2_))
         {
         }
         addr123:
         switch(§§pop())
         {
            case 0:
            case 1:
               break;
            case 2:
               this.dropIsoIcon(param1.getBody() as DropIconVO);
               if(_loc4_ || Boolean(_loc2_))
               {
                  break;
               }
         }
      }
      
      private function drop2dIcon(param1:DropIconVO) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:Point = null;
         if(_loc7_)
         {
            if(!this.assetsAvailable())
            {
               if(_loc7_ || Boolean(param1))
               {
                  this._dropIconQueue.push(param1);
                  if(_loc6_)
                  {
                  }
               }
            }
            var _loc2_:DisplayObject = this.generateDropIcon(param1.type,param1.isEventGood);
            var _loc3_:ViewForegroundMediator = facade.retrieveMediator(ViewForegroundMediator.NAME) as ViewForegroundMediator;
            if(_loc7_)
            {
               if(!param1.isoTo2D)
               {
                  _loc4_ = new Point(param1.startPoint.x,param1.startPoint.y);
               }
               §§goto(addr86);
            }
            _loc4_ = Sprite(_loc3_.getViewComponent()).localToGlobal(param1.startPoint);
            if(!_loc6_)
            {
               addr86:
               _loc2_.x = _loc4_.x;
               if(_loc7_)
               {
                  addr92:
                  _loc2_.y = _loc4_.y;
               }
               var _loc5_:FieldInfoLayerProxy = facade.retrieveProxy(FieldInfoLayerProxy.NAME) as FieldInfoLayerProxy;
               if(!_loc6_)
               {
                  _loc2_.scaleX = _loc5_.isoView.currentZoom;
                  if(!_loc6_)
                  {
                     _loc2_.scaleY = _loc5_.isoView.currentZoom;
                     if(_loc6_ && Boolean(param1))
                     {
                     }
                  }
                  this.component.addChild(_loc2_);
                  if(_loc7_ || Boolean(_loc2_))
                  {
                     this._animationStrategy.drop(_loc2_,param1);
                  }
               }
               return;
            }
            §§goto(addr92);
         }
      }
      
      private function dropIsoIcon(param1:DropIconVO) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            if(!this.assetsAvailable())
            {
               if(_loc4_ || _loc3_)
               {
                  this._dropIconQueue.push(param1);
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            var _loc2_:DisplayObject = this.generateDropIcon(param1.type,param1.isEventGood);
            if(!(_loc3_ && _loc3_))
            {
               sendNotification(ApplicationNotificationConstants.ISOVIEW_DROPICON_DROP,{
                  "presentation":_loc2_,
                  "data":param1
               });
            }
            return;
         }
      }
      
      private function clean() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         while(this.component.numChildren > 0)
         {
            this.component.removeChildAt(0);
            if(!(_loc2_ || Boolean(this)))
            {
               break;
            }
         }
      }
      
      private function generateDropIcon(param1:String, param2:Boolean) : Sprite
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:Bitmap = null;
         var _loc4_:EventProxy = super.facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         if(_loc6_)
         {
            addr103:
            addr93:
            addr91:
            addr92:
            if(!param2)
            {
               §§push(this._fileRuntimeLoadServiceProxy);
            }
            §§push(§§pop().service);
            §§push("gui_infield_dropIcons");
            §§push("drop_");
            if(_loc6_ || Boolean(this))
            {
               addr102:
               §§push(§§pop() + param1);
            }
            _loc3_ = §§pop().getBitmap(§§pop(),§§pop());
            §§goto(addr106);
         }
         §§push(this._fileRuntimeLoadServiceProxy);
         if(_loc6_)
         {
            §§push(§§pop().service);
            if(_loc6_ || Boolean(_loc3_))
            {
               §§push(_loc4_.currentRunningEventQuestGfxId + "_gui_infield_dropIcons");
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  §§push("drop_");
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     §§push(param1);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc6_)
                        {
                        }
                        §§goto(addr106);
                     }
                     else
                     {
                        §§goto(addr102);
                     }
                  }
                  _loc3_ = §§pop().getBitmap(§§pop(),§§pop());
                  addr106:
                  var _loc5_:Sprite = new Sprite();
                  _loc5_.addChild(_loc3_);
                  return _loc5_;
               }
               §§goto(addr103);
            }
            §§goto(addr93);
         }
         else
         {
            §§goto(addr91);
         }
      }
      
      public function resumeDropAfterLoading(param1:DropIconVO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            §§push(param1.state);
            if(!(_loc2_ && _loc3_))
            {
               §§push(DropIconVO.STATE_BOUNCE);
               if(_loc3_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc3_)
                     {
                        this.dropIsoIcon(param1);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(param1.state);
                  }
                  §§goto(addr77);
               }
               §§goto(addr66);
            }
            addr66:
            if(§§pop() == §§pop())
            {
               if(_loc3_ || _loc3_)
               {
                  this.drop2dIcon(param1);
               }
            }
            addr77:
            return;
            §§push(DropIconVO.STATE_FLY);
         }
         §§goto(addr77);
      }
      
      private function assetsAvailable() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = null;
         if(_loc3_)
         {
            §§push(this._loadTaskTriggered);
            if(!_loc2_)
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
                  addr52:
                  _loc1_ = ["gui_infield_dropIcons"];
                  if(_loc3_)
                  {
                     this._preloadDoneNotification = "preloadDoneNotification_DropIcons";
                     if(_loc3_ || _loc2_)
                     {
                        §§push(this._fileRuntimeLoadServiceProxy);
                        if(!_loc2_)
                        {
                           §§goto(addr97);
                        }
                        addr97:
                        §§push(§§pop().service);
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           §§pop().addEventListener(this._preloadDoneNotification,this.handleIconsLoaded);
                           addr110:
                           if(_loc3_)
                           {
                              §§push(this._fileRuntimeLoadServiceProxy);
                           }
                           §§push(true);
                        }
                        §§pop().checkSWFArrayLoaded(_loc1_,this._preloadDoneNotification);
                        if(_loc3_)
                        {
                        }
                        return false;
                        §§push(§§pop().service);
                     }
                  }
                  this._loadTaskTriggered = true;
                  if(!_loc2_)
                  {
                     §§goto(addr97);
                  }
                  else
                  {
                     §§goto(addr110);
                  }
               }
               else
               {
                  §§push(this._fileRuntimeLoadServiceProxy.service.libAllReadyLoaded("gui_infield_dropIcons"));
                  if(_loc3_ || _loc2_)
                  {
                     addr44:
                     if(!§§pop())
                     {
                        §§goto(addr52);
                     }
                     §§goto(addr110);
                  }
               }
               return §§pop();
            }
            §§goto(addr29);
         }
         §§push(false);
         if(_loc3_)
         {
            addr29:
            return §§pop();
         }
         §§goto(addr44);
      }
      
      private function handleIconsLoaded(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._loadTaskTriggered = false;
            if(!(_loc2_ && _loc2_))
            {
               this._fileRuntimeLoadServiceProxy.service.removeEventListener(this._preloadDoneNotification,this.handleIconsLoaded);
            }
         }
         while(this._dropIconQueue.length)
         {
            this.resumeDropAfterLoading(this._dropIconQueue.pop());
            if(!_loc3_)
            {
               break;
            }
         }
      }
      
      private function get component() : SpriteVisualElement
      {
         return super.viewComponent as SpriteVisualElement;
      }
      
      public function dropIcon(param1:DropIconVO, param2:String) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:* = param2;
         if(!(_loc4_ && Boolean(param2)))
         {
            §§push(ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP);
            if(_loc5_ || Boolean(this))
            {
               §§goto(addr108);
            }
            addr108:
            §§push(_loc3_);
            if(!(_loc4_ && Boolean(param2)))
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && Boolean(param2)))
                  {
                     §§push(0);
                     if(_loc4_)
                     {
                        addr117:
                     }
                  }
                  §§goto(addr122);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.DROPICON_HANDLE_ISO_DROP);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr122:
            switch(§§pop())
            {
               case 0:
                  param1.state = DropIconVO.STATE_FLY;
                  if(_loc5_ || Boolean(param1))
                  {
                     this.drop2dIcon(param1);
                     if(_loc4_ && Boolean(_loc3_))
                     {
                        addr50:
                        break;
                     }
                  }
                  break;
               case 1:
                  param1.state = DropIconVO.STATE_BOUNCE;
                  if(_loc5_)
                  {
                     this.dropIsoIcon(param1);
                     if(_loc5_)
                     {
                     }
                     break;
                  }
                  §§goto(addr50);
            }
            return;
            §§push(_loc3_);
         }
         §§push(1);
         if(_loc5_ || Boolean(_loc3_))
         {
            §§goto(addr117);
         }
         §§goto(addr122);
      }
   }
}

