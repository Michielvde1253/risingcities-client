package net.bigpoint.cityrama.view.field
{
   import flash.display.Sprite;
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.dropIcons.vo.DropIconVO;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.FieldInfoLayerProxy;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.cityrama.view.field.strategys.DropIconAnimationEvent;
   import net.bigpoint.cityrama.view.field.strategys.DropIconIsoAnimationStrategyHQ;
   import net.bigpoint.cityrama.view.field.strategys.DropIconIsoAnimationStrategyLQ;
   import net.bigpoint.cityrama.view.field.strategys.IDropIconAnimationStrategy;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ViewForegroundMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "ViewForegroundMediator";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || ViewForegroundMediator)
      {
         NAME = "ViewForegroundMediator";
      }
      
      private var _dropIconAnimationStrategy:IDropIconAnimationStrategy;
      
      private var _optionsettings:OptionsGlobalVariables;
      
      private var _animationLoader:BriskMCDynaLib;
      
      private var _infoLayerProxy:FieldInfoLayerProxy;
      
      public function ViewForegroundMediator(param1:String, param2:Sprite)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param2)))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._optionsettings = OptionsGlobalVariables.getInstance();
            if(_loc1_)
            {
               if(this._optionsettings.highQuality)
               {
                  if(_loc1_)
                  {
                     this._dropIconAnimationStrategy = new DropIconIsoAnimationStrategyHQ();
                     if(_loc1_)
                     {
                        §§push(this._dropIconAnimationStrategy);
                        if(!_loc2_)
                        {
                           §§pop().addEventListener(this._dropIconAnimationStrategy.finishEvent.type,this.onDropComplete);
                           if(_loc1_ || _loc2_)
                           {
                           }
                           addr72:
                           §§push(this._dropIconAnimationStrategy);
                        }
                        §§pop().prepare(facade);
                        if(_loc1_ || Boolean(this))
                        {
                           this._infoLayerProxy = facade.retrieveProxy(FieldInfoLayerProxy.NAME) as FieldInfoLayerProxy;
                        }
                     }
                  }
               }
               else
               {
                  this._dropIconAnimationStrategy = new DropIconIsoAnimationStrategyLQ();
                  if(!_loc2_)
                  {
                     §§goto(addr72);
                  }
               }
            }
            §§goto(addr72);
         }
      }
      
      private function onDropComplete(param1:DropIconAnimationEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            sendNotification(ApplicationNotificationConstants.DROPICON_HANDLE_2D_LAYER_DROP,param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.ISOVIEW_DROPICON_DROP,ApplicationNotificationConstants.QUALITY_CHANGED,ApplicationNotificationConstants.SHOW_RENTCOLLECTOR_ANIMATION];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:Sprite = null;
         var _loc4_:DropIconVO = null;
         §§push(param1.getName());
         if(_loc6_ || _loc2_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc5_:* = _loc2_;
         if(_loc6_)
         {
            §§push(ApplicationNotificationConstants.ISOVIEW_DROPICON_DROP);
            if(_loc6_ || Boolean(param1))
            {
               §§push(_loc5_);
               if(!_loc7_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc7_)
                     {
                        §§push(0);
                        if(_loc7_)
                        {
                           addr547:
                        }
                     }
                     §§goto(addr552);
                  }
                  else
                  {
                     §§push(ApplicationNotificationConstants.QUALITY_CHANGED);
                     if(!_loc7_)
                     {
                        §§push(_loc5_);
                        if(_loc7_ && _loc2_)
                        {
                        }
                        addr543:
                        if(§§pop() !== §§pop())
                        {
                           §§push(3);
                        }
                        §§goto(addr552);
                     }
                  }
               }
               if(§§pop() === §§pop())
               {
                  if(!(_loc7_ && Boolean(this)))
                  {
                     §§push(1);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                     }
                  }
                  §§goto(addr552);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.SHOW_RENTCOLLECTOR_ANIMATION);
               }
            }
            §§goto(addr543);
            §§push(_loc5_);
         }
         §§push(2);
         if(!_loc7_)
         {
            §§goto(addr547);
         }
         addr552:
         switch(§§pop())
         {
            case 0:
               _loc3_ = param1.getBody().presentation as Sprite;
               _loc4_ = param1.getBody().data as DropIconVO;
               if(_loc6_ || _loc2_)
               {
                  this.component.addChild(_loc3_);
                  if(!_loc7_)
                  {
                     §§push(this._dropIconAnimationStrategy);
                     if(_loc6_)
                     {
                        §§pop().drop(_loc3_,_loc4_);
                        if(_loc6_)
                        {
                           break;
                        }
                     }
                     else
                     {
                        addr369:
                        §§pop().prepare(facade);
                        if(!(_loc7_ && Boolean(this)))
                        {
                           addr378:
                           break;
                        }
                        addr403:
                        §§push(this._animationLoader);
                        if(!_loc7_)
                        {
                           §§pop().addEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.initRentCollectorAnimation);
                           if(_loc6_ || Boolean(param1))
                           {
                              addr419:
                              §§push(this._animationLoader);
                              if(_loc6_)
                              {
                                 addr423:
                                 §§push("harvesthelper_rent_animation");
                                 if(!(_loc7_ && Boolean(this)))
                                 {
                                    §§pop().dynaMCSourceName = §§pop();
                                    if(_loc7_ && Boolean(param1))
                                    {
                                    }
                                 }
                                 addr449:
                                 §§pop().dynaLibName = §§pop();
                                 if(_loc6_ || Boolean(param1))
                                 {
                                 }
                              }
                           }
                           addr439:
                           §§push(this._animationLoader);
                           if(_loc7_ && Boolean(this))
                           {
                           }
                           addr472:
                           if(§§pop().movieClip)
                           {
                              if(_loc6_)
                              {
                              }
                           }
                           addr478:
                           break;
                        }
                        §§goto(addr449);
                        §§push("gui_production_animation");
                     }
                     addr476:
                     this.createRentCollectorAnimation();
                     §§goto(addr478);
                  }
                  else
                  {
                     addr206:
                     §§push(this._dropIconAnimationStrategy);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§push(this._dropIconAnimationStrategy);
                        if(_loc6_ || Boolean(_loc3_))
                        {
                           §§push(§§pop().finishEvent);
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              addr232:
                              §§pop().addEventListener(§§pop().type,this.onDropComplete);
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 §§push(this._dropIconAnimationStrategy);
                                 if(!(_loc7_ && _loc2_))
                                 {
                                    §§pop().prepare(facade);
                                    if(!_loc6_)
                                    {
                                       §§goto(addr439);
                                    }
                                    else
                                    {
                                       addr256:
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr369);
                                 }
                                 §§goto(addr378);
                              }
                              §§goto(addr439);
                           }
                        }
                        else
                        {
                           addr325:
                           §§push(§§pop().finishEvent);
                           if(!(_loc7_ && Boolean(this)))
                           {
                              addr361:
                              if(§§pop().hasEventListener(§§pop().type))
                              {
                                 if(_loc6_ || _loc2_)
                                 {
                                    §§push(this._dropIconAnimationStrategy);
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                       addr352:
                                       §§push(this._dropIconAnimationStrategy);
                                    }
                                    §§goto(addr369);
                                 }
                                 addr367:
                                 §§goto(addr369);
                                 §§push(this._dropIconAnimationStrategy);
                              }
                              this._dropIconAnimationStrategy = new DropIconIsoAnimationStrategyLQ();
                              if(!_loc7_)
                              {
                                 §§goto(addr367);
                              }
                           }
                        }
                        addr355:
                        §§pop().removeEventListener(§§pop().type,this.onDropComplete);
                        if(!_loc7_)
                        {
                           §§goto(addr361);
                        }
                     }
                     else
                     {
                        addr321:
                        §§push(this._dropIconAnimationStrategy);
                        if(_loc6_)
                        {
                           §§goto(addr325);
                        }
                     }
                     §§goto(addr355);
                     §§push(§§pop().finishEvent);
                  }
                  §§push(this._animationLoader);
                  if(_loc6_)
                  {
                     §§pop().forceExternalCreation();
                     if(!(_loc6_ || Boolean(_loc3_)))
                     {
                        §§goto(addr476);
                     }
                  }
                  else
                  {
                     §§goto(addr472);
                  }
                  §§goto(addr439);
               }
               addr469:
               break;
            case 1:
               §§push(this._optionsettings.highQuality);
               if(!_loc7_)
               {
                  if(§§pop())
                  {
                     if(_loc6_ || Boolean(this))
                     {
                        §§push(this._dropIconAnimationStrategy);
                        if(_loc6_ || _loc2_)
                        {
                           §§push(§§pop() is DropIconIsoAnimationStrategyLQ);
                           if(!_loc7_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    §§push(this._dropIconAnimationStrategy);
                                    if(!_loc7_)
                                    {
                                       §§push(§§pop().finishEvent);
                                       if(_loc6_ || Boolean(_loc3_))
                                       {
                                          §§push(null);
                                          if(!(_loc7_ && _loc2_))
                                          {
                                             §§push(§§pop() == §§pop());
                                             if(_loc6_ || Boolean(_loc3_))
                                             {
                                             }
                                          }
                                          addr275:
                                          §§push(§§pop() == §§pop());
                                          if(_loc6_)
                                          {
                                             §§push(!§§pop());
                                             if(_loc6_ || Boolean(param1))
                                             {
                                                addr286:
                                                if(§§pop())
                                                {
                                                   if(_loc6_)
                                                   {
                                                   }
                                                }
                                             }
                                             addr304:
                                             if(§§pop())
                                             {
                                                if(!(_loc7_ && Boolean(_loc3_)))
                                                {
                                                   §§push(this._dropIconAnimationStrategy);
                                                   if(_loc6_ || Boolean(_loc3_))
                                                   {
                                                      §§goto(addr321);
                                                   }
                                                }
                                             }
                                             §§goto(addr378);
                                          }
                                       }
                                       addr274:
                                       §§goto(addr275);
                                       §§push(null);
                                    }
                                 }
                                 §§goto(addr367);
                              }
                              §§goto(addr256);
                           }
                           §§pop();
                           if(_loc6_)
                           {
                              §§push(this._dropIconAnimationStrategy);
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 §§goto(addr304);
                                 §§push(§§pop() is DropIconIsoAnimationStrategyHQ);
                              }
                              §§goto(addr321);
                           }
                        }
                        §§goto(addr369);
                     }
                     §§goto(addr403);
                  }
                  else
                  {
                     §§push(this._dropIconAnimationStrategy);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        addr266:
                        §§goto(addr274);
                        §§push(§§pop().finishEvent);
                     }
                  }
                  §§goto(addr352);
               }
               §§push(!§§pop());
               if(!_loc7_)
               {
                  §§push(§§pop());
                  if(_loc6_ || _loc2_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc7_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc6_)
                           {
                              §§push(this._dropIconAnimationStrategy);
                              if(!_loc7_)
                              {
                                 §§push(this._dropIconAnimationStrategy);
                                 if(_loc6_)
                                 {
                                    §§push(§§pop().finishEvent);
                                    if(!(_loc7_ && _loc2_))
                                    {
                                       §§push(Boolean(§§pop().hasEventListener(§§pop().type)));
                                       if(_loc6_)
                                       {
                                       }
                                       §§goto(addr286);
                                    }
                                    §§goto(addr361);
                                 }
                                 addr186:
                                 §§push(§§pop().finishEvent);
                                 if(!_loc7_)
                                 {
                                    §§pop().removeEventListener(§§pop().type,this.onDropComplete);
                                    if(_loc6_)
                                    {
                                       addr195:
                                       this._dropIconAnimationStrategy = new DropIconIsoAnimationStrategyHQ();
                                       if(!(_loc7_ && Boolean(param1)))
                                       {
                                          §§goto(addr206);
                                       }
                                       §§goto(addr419);
                                    }
                                    §§goto(addr476);
                                 }
                                 §§goto(addr232);
                              }
                              §§goto(addr321);
                           }
                           §§goto(addr403);
                        }
                     }
                  }
                  §§goto(addr286);
               }
               if(§§pop())
               {
                  if(_loc6_)
                  {
                     §§push(this._dropIconAnimationStrategy);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§push(this._dropIconAnimationStrategy);
                        if(_loc6_)
                        {
                           §§goto(addr186);
                        }
                        §§goto(addr206);
                     }
                     else
                     {
                        §§goto(addr266);
                     }
                  }
                  else
                  {
                     addr392:
                     this._animationLoader = new BriskMCDynaLib();
                     if(!(_loc7_ && Boolean(this)))
                     {
                        §§goto(addr403);
                     }
                  }
                  §§goto(addr469);
               }
               §§goto(addr195);
            case 2:
               §§push(this._animationLoader);
               if(_loc6_)
               {
                  if(!§§pop())
                  {
                     if(_loc6_ || _loc2_)
                     {
                        §§goto(addr392);
                     }
                     §§goto(addr403);
                  }
                  else
                  {
                     §§push(this._animationLoader);
                  }
                  §§goto(addr439);
               }
               §§goto(addr423);
         }
      }
      
      private function initRentCollectorAnimation(param1:BriskMCDynaLibEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this._animationLoader);
            if(_loc2_ || Boolean(this))
            {
               §§pop().removeEventListener(BriskMCDynaLibEvent.LOAD_COMPLETE,this.initRentCollectorAnimation);
               §§goto(addr63);
            }
            if(§§pop().movieClip)
            {
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr63);
         }
         this.createRentCollectorAnimation();
         addr63:
         if(!_loc3_)
         {
            §§push(this._animationLoader);
         }
      }
      
      private function createRentCollectorAnimation() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BitmapClip = new BitmapClip(this._animationLoader.movieClip,"harvesthelper_rent_animation",20,true);
         if(_loc3_ || _loc2_)
         {
            _loc1_.x = this._infoLayerProxy.isoView.currentX;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr66);
         }
         _loc1_.y = this._infoLayerProxy.isoView.currentY;
         if(!_loc2_)
         {
            addr66:
            _loc1_.removeAfterPlay = true;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr76:
               this.component.addChild(_loc1_);
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr89);
            }
            _loc1_.play();
            addr89:
            return;
         }
         §§goto(addr76);
      }
      
      protected function get component() : Sprite
      {
         return viewComponent as Sprite;
      }
   }
}

