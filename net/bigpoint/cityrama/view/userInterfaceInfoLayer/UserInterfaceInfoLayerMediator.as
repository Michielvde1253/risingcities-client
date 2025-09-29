package net.bigpoint.cityrama.view.userInterfaceInfoLayer
{
   import com.greensock.TweenMax;
   import flash.events.Event;
   import flash.geom.Point;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.view.application.ApplicationMediator;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.AbstractUIInfolayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.AssistantUiInfolayerContent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.GoodUiInfolayerContent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.ImprovementUiInfolayerContent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.MasteryCallengeUiInfolayerComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.PlayfieldItemUiInfolayerContent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.SimpleTextUiInfolayerContent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AbstractUIInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.AssistantUiInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.GoodUiInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.ImprovementUiInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.MasteryChallengeUiInfolayerComponentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.PlayfieldItemUiInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.SimpleTextUiInfolayerContentVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.facade.Facade;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import spark.components.Group;
   
   public class UserInterfaceInfoLayerMediator extends Mediator
   {
      public static const NAME:String = "UserInterfaceInfoLayerMediator";
      
      public static const LINE_AUTO_SELECT:uint = 4294967295;
      
      public static const DELAY_SMOOTH:Number = 0.5;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "UserInterfaceInfoLayerMediator";
         if(!(_loc2_ && _loc2_))
         {
            LINE_AUTO_SELECT = uint.MAX_VALUE;
            if(_loc1_)
            {
            }
         }
         §§goto(addr46);
      }
      
      public static const DELAY_NONE:Number = 0;
      
      if(_loc1_)
      {
         DELAY_SMOOTH = 0.5;
      }
      addr46:
      
      private var _parentMediator:Mediator;
      
      private var _uiLineList:Vector.<UiInfolayerAlignmentLine>;
      
      private var _autoDestroy:Boolean;
      
      private var _delay:Number;
      
      public function UserInterfaceInfoLayerMediator(param1:Vector.<UiInfolayerAlignmentLine>, param2:Mediator, param3:Number = 0, param4:Boolean = true)
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(_loc7_ || Boolean(param1))
         {
            this._parentMediator = param2;
            if(!(_loc6_ && Boolean(this)))
            {
               this._uiLineList = param1;
               if(_loc7_)
               {
               }
            }
            var _loc5_:ApplicationMediator = Facade.getInstance().retrieveMediator(ApplicationMediator.NAME) as ApplicationMediator;
            §§goto(addr51);
         }
         this._autoDestroy = param4;
         if(!_loc6_)
         {
            this._delay = param3;
         }
         addr51:
         if(!(_loc6_ && Boolean(param2)))
         {
            super(NAME + param2.getMediatorName(),_loc5_.component.mainView.uiInfolayerView);
         }
      }
      
      private static function getBuiltViewByVO(param1:AbstractUIInfolayerContentVo) : AbstractUIInfolayerComponent
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:AbstractUIInfolayerComponent = null;
         if(_loc3_)
         {
            §§push(param1 is SimpleTextUiInfolayerContentVo);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     _loc2_ = new SimpleTextUiInfolayerContent();
                  }
                  addr113:
                  _loc2_ = new AssistantUiInfolayerContent();
                  addr117:
                  _loc2_.data = param1;
                  §§goto(addr120);
               }
               §§push(param1 is ImprovementUiInfolayerContentVo);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        _loc2_ = new ImprovementUiInfolayerContent();
                     }
                     addr74:
                     _loc2_ = new GoodUiInfolayerContent();
                     §§push(param1 is MasteryChallengeUiInfolayerComponentVo);
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                  }
                  §§push(param1 is PlayfieldItemUiInfolayerContentVo);
                  if(_loc3_)
                  {
                     addr61:
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                        }
                        addr103:
                        _loc2_ = new MasteryCallengeUiInfolayerComponent();
                        §§push(param1 is AssistantUiInfolayerContentVo);
                     }
                     §§push(param1 is GoodUiInfolayerContentVo);
                     if(_loc3_ || Boolean(param1))
                     {
                        if(§§pop())
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr74);
                           }
                           §§goto(addr120);
                        }
                        §§goto(addr74);
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§goto(addr103);
                  }
                  addr120:
                  return _loc2_;
               }
               §§goto(addr103);
            }
            if(§§pop())
            {
               if(_loc3_)
               {
               }
               §§goto(addr113);
            }
            §§goto(addr117);
         }
         _loc2_ = new PlayfieldItemUiInfolayerContent();
         §§goto(addr61);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this._autoDestroy)
            {
               if(_loc2_)
               {
                  this._parentMediator.getViewComponent().addEventListener(Event.REMOVED_FROM_STAGE,this.parentMediatorViewComponentRemoved);
               }
            }
         }
      }
      
      private function parentMediatorViewComponentRemoved(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            facade.removeMediator(getMediatorName());
         }
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this._parentMediator.getViewComponent().removeEventListener(Event.REMOVED_FROM_STAGE,this.parentMediatorViewComponentRemoved);
            if(_loc1_)
            {
               TweenMax.killDelayedCallsTo(this.showInfoLayer);
               if(_loc2_)
               {
               }
               §§goto(addr46);
            }
         }
         this.component.removeAllElements();
         addr46:
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.SHOW_UI_INFOLAYER,ApplicationNotificationConstants.HIDE_UI_INFOLAYER];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:AbstractUIInfolayerContentVo = null;
         if(!_loc5_)
         {
            TweenMax.killDelayedCallsTo(this.showInfoLayer);
         }
         §§push(param1.getName());
         loop0:
         while(true)
         {
            var _loc3_:* = §§pop();
            if(!_loc5_)
            {
               §§push(ApplicationNotificationConstants.SHOW_UI_INFOLAYER);
               if(_loc4_ || Boolean(param1))
               {
                  §§push(_loc3_);
                  if(_loc4_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc5_ && Boolean(this))
                        {
                        }
                        addr163:
                        switch(§§pop())
                        {
                           case 0:
                              §§push(param1.getType());
                              if(!_loc5_)
                              {
                                 §§push(§§pop() == null);
                                 if(_loc4_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc5_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                    addr54:
                                    if(§§pop())
                                    {
                                       if(!(_loc5_ && Boolean(_loc2_)))
                                       {
                                          addr62:
                                          _loc2_ = param1.getBody() as AbstractUIInfolayerContentVo;
                                          if(!(_loc5_ && _loc3_))
                                          {
                                             TweenMax.delayedCall(this._delay,this.showInfoLayer,[_loc2_]);
                                          }
                                       }
                                    }
                                    break loop0;
                                 }
                                 §§pop();
                                 if(!_loc5_)
                                 {
                                    §§push(this.getMediatorName().indexOf(param1.getType()) == -1);
                                    if(_loc4_)
                                    {
                                       §§push(!§§pop());
                                    }
                                    §§goto(addr54);
                                 }
                              }
                              continue;
                              §§goto(addr62);
                              break;
                           case 1:
                              this.component.removeAllElements();
                              if(_loc4_ || _loc3_)
                              {
                                 break loop0;
                              }
                        }
                     }
                     else
                     {
                        §§push(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
                     }
                     addr150:
                     §§push(1);
                     if(_loc5_ && Boolean(this))
                     {
                     }
                     §§goto(addr163);
                  }
                  addr149:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr150);
                  }
                  else
                  {
                     §§push(2);
                  }
                  §§goto(addr163);
               }
               §§goto(addr149);
               §§push(_loc3_);
            }
            §§push(0);
            if(_loc5_ && Boolean(param1))
            {
            }
            §§goto(addr163);
         }
      }
      
      private function showInfoLayer(param1:AbstractUIInfolayerContentVo) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            if(param1 == null)
            {
               if(_loc4_)
               {
                  return;
               }
            }
            else
            {
               this.validateLines();
            }
         }
         var _loc2_:AbstractUIInfolayerComponent = getBuiltViewByVO(param1);
         if(!_loc3_)
         {
            this.calculateAndUpdatePos(_loc2_,param1);
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr67);
         }
         this.component.addElement(_loc2_);
         addr67:
      }
      
      private function validateLines() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = null;
         for each(_loc1_ in this._uiLineList)
         {
            if(_loc5_ || Boolean(_loc1_))
            {
               _loc1_.validatePosition();
            }
         }
      }
      
      private function calculateAndUpdatePos(param1:AbstractUIInfolayerComponent, param2:AbstractUIInfolayerContentVo) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:UserInterfaceInfoLayerAlignLineVo = this.selectLine(param2).lineVo;
         if(!_loc4_)
         {
            if(_loc3_ == null)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            else if(_loc3_.layout == UserInterfaceInfoLayerAlignLineVo.LAYOUT_HORIZONTAL)
            {
               if(!(_loc4_ && Boolean(param2)))
               {
                  if(param2.pos.x > _loc3_.to.x)
                  {
                     if(!_loc4_)
                     {
                        param2.pos.x = _loc3_.to.x;
                        if(_loc4_ && Boolean(this))
                        {
                        }
                        addr90:
                        param2.pos.x = _loc3_.from.x;
                        if(_loc5_ || Boolean(param2))
                        {
                        }
                        param2.alignment = _loc3_.alignment;
                     }
                  }
                  if(param2.pos.x < _loc3_.from.x)
                  {
                     if(_loc5_)
                     {
                        §§goto(addr90);
                     }
                     addr117:
                     param1.top = _loc3_.from.y;
                     if(_loc5_)
                     {
                        §§goto(addr90);
                     }
                  }
               }
               param1.left = param2.pos.x;
               if(!_loc4_)
               {
                  §§goto(addr117);
               }
               §§goto(addr90);
            }
            return;
         }
      }
      
      private function selectLine(param1:AbstractUIInfolayerContentVo) : UiInfolayerAlignmentLine
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:UiInfolayerAlignmentLine = null;
         var _loc3_:UiInfolayerAlignmentLine = null;
         for each(_loc3_ in this._uiLineList)
         {
            if(!(_loc7_ && Boolean(this)))
            {
               §§push(param1.lineId);
               if(_loc6_)
               {
                  if(§§pop() == _loc3_.lineVo.lineId)
                  {
                     if(!_loc7_)
                     {
                        return _loc3_;
                     }
                     addr71:
                     _loc2_ = _loc3_;
                     if(Point.distance(new Point(0,_loc3_.lineVo.from.y),new Point(0,param1.pos.y)) >= Point.distance(new Point(0,_loc2_.lineVo.from.y),new Point(0,param1.pos.y)))
                     {
                        continue;
                     }
                  }
                  addr112:
                  _loc2_ = _loc3_;
                  continue;
               }
               addr55:
               if(§§pop() != LINE_AUTO_SELECT)
               {
                  continue;
               }
               if(_loc6_)
               {
                  if(_loc2_ == null)
                  {
                     if(_loc6_)
                     {
                        §§goto(addr71);
                     }
                  }
                  §§goto(addr71);
               }
               §§goto(addr112);
            }
            §§goto(addr55);
            §§push(param1.lineId);
         }
         if(_loc6_ || Boolean(this))
         {
            if(_loc2_ != null)
            {
               if(!_loc7_)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function get component() : Group
      {
         return super.getViewComponent() as Group;
      }
   }
}

