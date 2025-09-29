package net.bigpoint.cityrama.view.homeImprovement.improvementStore
{
   import com.greensock.TweenLite;
   import flash.events.Event;
   import flash.geom.Point;
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.common.vo.RewardImprovementItemComponentVo;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementStoreAnimationLayerVo;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.sound.StaticSoundDelegate;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.Events.ImprovementStoreItemRendererEvent;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.ImprovementStoreAnimationGrid;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.ImprovementStoreDataGrid;
   import net.bigpoint.cityrama.view.homeImprovement.improvementStore.ui.components.skins.ImprovementStoreRewardSkinClass;
   import net.bigpoint.cityrama.view.ingameStore.ui.components.IngameStoreBook;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UserInterfaceInfoLayerMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ImprovementStoreAnimationMediator extends Mediator implements IMediator
   {
      public static const NAME:String = "ImprovementStoreAnimationMediator";
      
      private static const START:String = "START";
      
      private static const SPAWN:String = "SPAWN";
      
      private static const IDLE:String = "IDLE";
      
      private static const LINEID_0:uint = 0;
      
      private static const LINEID_1:uint = 1;
      
      private static const animationDelay:Number = 1;
      
      private static const animationDuration:Number = 0.5;
      
      private static const spawnDelay:Number = 0.5;
      
      public static const spawnDuration:Number = 0.5;
      
      private static const scrollDuration:Number = 0.3;
      
      private static const scrollDelay:Number = 1;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc2_)
      {
         NAME = "ImprovementStoreAnimationMediator";
         if(!(_loc1_ && _loc2_))
         {
            START = "START";
            if(_loc1_)
            {
            }
            addr130:
            scrollDuration = 0.3;
            if(!_loc1_)
            {
               addr135:
               scrollDelay = 1;
            }
            §§goto(addr138);
         }
         addr51:
         IDLE = "IDLE";
         if(!(_loc1_ && ImprovementStoreAnimationMediator))
         {
            LINEID_0 = 0;
            if(_loc2_)
            {
               addr73:
               LINEID_1 = 1;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr138);
            }
            addr103:
            spawnDelay = 0.5;
            if(_loc2_ || _loc1_)
            {
               spawnDuration = 0.5;
               if(_loc1_ && ImprovementStoreAnimationMediator)
               {
               }
               addr138:
               return;
            }
            §§goto(addr130);
         }
         animationDelay = 1;
         if(!(_loc1_ && _loc1_))
         {
            animationDuration = 0.5;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr103);
            }
         }
         §§goto(addr135);
      }
      
      private static const ANIMATION:String = "ANIMATION";
      
      if(_loc2_ || _loc2_)
      {
         SPAWN = "SPAWN";
         if(_loc1_)
         {
         }
         §§goto(addr73);
      }
      §§goto(addr51);
      
      private const ANIMATIONSTEPS:Array;
      
      private var _data:ImprovementStoreAnimationLayerVo;
      
      private var _component:ImprovementStoreAnimationGrid;
      
      private var _nextAnimationStep:int;
      
      private var _improvementAnimationDelay:TweenLite;
      
      private var _spawnAnimationStopDelay:TweenLite;
      
      private var _pageScrollDelay:TweenLite;
      
      private var _baseCount:int;
      
      private var _currentPage:int;
      
      public function ImprovementStoreAnimationMediator(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.ANIMATIONSTEPS = [START,ANIMATION,SPAWN,IDLE];
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr40);
         }
         super(NAME,param1);
         addr40:
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1 is ImprovementStoreAnimationLayerVo)
            {
               if(_loc3_)
               {
               }
               addr39:
               this.setupListeners();
            }
            §§goto(addr41);
         }
         this._data = param1 as ImprovementStoreAnimationLayerVo;
         if(_loc2_)
         {
            this.setInitialValues();
            if(_loc2_)
            {
            }
            addr41:
            return;
         }
         §§goto(addr39);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [ApplicationNotificationConstants.REALCURRENCY_CHANGED,ApplicationNotificationConstants.INGAMECURRENCY_CHANGED];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.getName();
         if(_loc3_)
         {
            §§push(ApplicationNotificationConstants.REALCURRENCY_CHANGED);
            if(!_loc4_)
            {
               §§goto(addr68);
            }
            addr68:
            §§push(_loc2_);
            if(_loc3_)
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(0);
                     if(_loc4_ && Boolean(_loc2_))
                     {
                     }
                  }
                  §§goto(addr77);
               }
               else
               {
                  §§push(ApplicationNotificationConstants.INGAMECURRENCY_CHANGED);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr77:
            switch(§§pop())
            {
               case 0:
               case 1:
                  this.checkResources();
                  if(!_loc4_)
                  {
                     break;
                  }
            }
            return;
            §§push(_loc2_);
         }
         §§push(1);
         if(_loc4_)
         {
         }
         §§goto(addr77);
      }
      
      private function setInitialValues() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            §§push(this._component);
            if(_loc3_)
            {
               if(!§§pop())
               {
                  if(!(_loc4_ && _loc2_))
                  {
                     this._component = new ImprovementStoreAnimationGrid();
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     addr94:
                     facade.removeMediator(UserInterfaceInfoLayerMediator.NAME + NAME);
                     if(_loc3_)
                     {
                        addr102:
                        facade.registerMediator(new UserInterfaceInfoLayerMediator(new <UiInfolayerAlignmentLine>[this._component.uiInfolayerAlignmentLineTop,this._component.uiInfolayerAlignmentLineBottom],this));
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                     addr147:
                     var _loc1_:Vector.<RewardImprovementItemComponentVo> = new Vector.<RewardImprovementItemComponentVo>(this._data.rewards.length);
                     var _loc2_:int = 0;
                     loop0:
                     while(true)
                     {
                        §§push(_loc2_);
                        loop1:
                        while(true)
                        {
                           §§push(this._baseCount);
                           while(true)
                           {
                              if(§§pop() < §§pop())
                              {
                                 _loc1_[_loc2_] = this._data.rewards.shift();
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    _loc1_[_loc2_].animationDelay = -1;
                                    if(_loc3_ || Boolean(_loc1_))
                                    {
                                    }
                                    §§goto(addr278);
                                 }
                                 §§push(_loc2_);
                                 if(!_loc4_)
                                 {
                                    §§push(this._baseCount);
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       if(§§pop() + §§pop() < _loc1_.length)
                                       {
                                          if(!_loc4_)
                                          {
                                             _loc1_[_loc2_ + this._baseCount] = this._data.rewards.splice(2 - _loc2_ % 3,1)[0];
                                             if(!_loc4_)
                                             {
                                                _loc1_[_loc2_ + this._baseCount].animationDelay = -1;
                                                if(_loc3_ || _loc3_)
                                                {
                                                }
                                                §§goto(addr278);
                                             }
                                             break;
                                          }
                                       }
                                       _loc2_++;
                                       if(!(_loc3_ || _loc3_))
                                       {
                                          break;
                                       }
                                       continue loop0;
                                    }
                                    continue;
                                 }
                                 continue loop1;
                              }
                              §§goto(addr264);
                           }
                           this._data.rewards = _loc1_;
                           if(!_loc4_)
                           {
                              this.checkResources();
                              if(!_loc4_)
                              {
                                 addr264:
                                 if(_loc3_)
                                 {
                                    break loop2;
                                 }
                                 this._component.data = this._data;
                                 if(!_loc4_)
                                 {
                                    addr278:
                                    this.container.contentGroup.addElement(this._component);
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       addr291:
                                       this._nextAnimationStep = 0;
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr298);
                                    }
                                    this.nextAnimationStep();
                                    §§goto(addr298);
                                 }
                                 addr298:
                                 return;
                              }
                              §§goto(addr291);
                           }
                           §§goto(addr278);
                        }
                     }
                  }
                  this._baseCount = ImprovementStoreRewardSkinClass.calculateRequestColumnCount(this._data.rewards.length);
                  §§goto(addr147);
               }
               §§push(this._component);
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr75:
               §§pop().addEventListener(ImprovementStoreItemRendererEvent.ITEM_OVER,this.component_ITEM_OVERHandler);
               if(!_loc4_)
               {
                  addr80:
                  if(facade.hasMediator(UserInterfaceInfoLayerMediator.NAME + NAME))
                  {
                     if(_loc4_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr147);
                  }
                  §§goto(addr102);
               }
               §§goto(addr94);
            }
            §§push(ImprovementStoreItemRendererEvent.ITEM_OUT);
            if(_loc3_ || _loc3_)
            {
               §§pop().addEventListener(§§pop(),this.component_ITEM_OUTHandler);
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr80);
            }
         }
         §§goto(addr75);
         §§push(this._component);
      }
      
      private function setupListeners() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._component);
            if(_loc1_ || _loc2_)
            {
               addr63:
               §§push(ImprovementStoreDataGrid.BUY_PACK);
               if(_loc1_ || Boolean(this))
               {
                  §§pop().addEventListener(§§pop(),this.handleBuy);
                  if(_loc1_)
                  {
                  }
                  addr103:
                  §§push(this._component);
               }
               §§pop().addEventListener(§§pop(),this.handleOpenTreasury);
               if(!(_loc2_ && _loc1_))
               {
                  §§push(this._component);
                  if(_loc1_ || _loc1_)
                  {
                     §§push(ImprovementStoreDataGrid.OPEN_CURRENCY_VIRTUAL);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        addr98:
                        §§pop().addEventListener(§§pop(),this.handleOpenTreasury);
                        if(_loc2_)
                        {
                        }
                        §§goto(addr110);
                     }
                     §§goto(addr107);
                  }
               }
               §§goto(addr103);
            }
            addr105:
            addr107:
            §§pop().addEventListener(§§pop(),this.handleSkip);
            addr110:
            return;
            §§push(ImprovementStoreAnimationGrid.SKIP_ANIMATION);
         }
         §§push(this._component);
         if(_loc1_ || Boolean(this))
         {
            §§push(ImprovementStoreDataGrid.OPEN_CURRENCY_REAL);
            if(_loc1_ || Boolean(this))
            {
               §§goto(addr63);
            }
            §§goto(addr98);
         }
         §§goto(addr105);
      }
      
      private function handleBuy(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            param1.stopPropagation();
         }
         var _loc2_:* = this._data.boosterpackVo.currencyType == ServerResConst.RESOURCE_REALCURRENCY;
         if(!(_loc3_ && Boolean(param1)))
         {
            sendNotification(ServerNotificationConstants.CLIENT_MESSAGE_IMPROVEMENT_BOOSTER_BUY,{
               "boosterId":this._data.boosterpackVo.config.id,
               "real":_loc2_
            });
            if(_loc3_)
            {
            }
            §§goto(addr75);
         }
         if(_loc2_)
         {
            if(_loc4_ || Boolean(this))
            {
               StaticSoundDelegate.playSound(StaticSoundDelegate.RC_SPEND);
            }
         }
         addr75:
      }
      
      private function handleOpenTreasury(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            param1.stopPropagation();
            if(!_loc3_)
            {
               if(param1.type == ImprovementStoreDataGrid.OPEN_CURRENCY_REAL)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr58:
               }
               else if(param1.type == ImprovementStoreDataGrid.OPEN_CURRENCY_VIRTUAL)
               {
                  if(!_loc3_)
                  {
                     addr66:
                     sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_VIRTUALCURRENCY);
                  }
               }
               §§goto(addr72);
            }
         }
         sendNotification(ApplicationNotificationConstants.OPEN_CURRENCY_PURCHASE,ServerResConst.RESOURCE_REALCURRENCY);
         if(!_loc3_)
         {
            §§goto(addr58);
         }
         else
         {
            §§goto(addr66);
         }
      }
      
      private function showPage(param1:int) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:int = 1;
         §§push(param1);
         if(!_loc5_)
         {
            §§push(int(§§pop() * 3));
         }
         var _loc3_:* = §§pop();
         var _loc4_:int = 0;
         loop0:
         while(true)
         {
            §§push(_loc4_);
            loop1:
            while(true)
            {
               §§push(this._baseCount);
               while(true)
               {
                  if(§§pop() >= §§pop())
                  {
                     if(_loc5_ && Boolean(this))
                     {
                     }
                     break;
                  }
                  §§push(_loc4_);
                  if(_loc6_)
                  {
                     §§push(_loc3_);
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        if(§§pop() < §§pop())
                        {
                           if(_loc5_ && Boolean(param1))
                           {
                           }
                        }
                        else
                        {
                           §§push(_loc4_);
                           if(_loc6_)
                           {
                              §§push(_loc3_);
                              if(_loc5_)
                              {
                                 continue;
                              }
                              if(§§pop() < §§pop() + 3)
                              {
                                 if(_loc6_ || Boolean(this))
                                 {
                                    §§push(this._data);
                                    if(_loc6_)
                                    {
                                       §§pop().rewards[_loc4_].animationDelay = _loc2_ * spawnDelay + scrollDuration;
                                       if(_loc6_)
                                       {
                                          §§push(_loc4_);
                                          if(_loc5_ && _loc3_)
                                          {
                                             continue loop1;
                                          }
                                       }
                                       break;
                                    }
                                    addr112:
                                    §§pop().rewards[_loc4_ + this._baseCount].animationDelay = (4 + _loc4_ % 3) * spawnDelay + scrollDuration;
                                    if(!(_loc5_ && Boolean(param1)))
                                    {
                                       addr135:
                                       _loc2_++;
                                       if(!_loc6_)
                                       {
                                          continue loop0;
                                       }
                                    }
                                    break;
                                 }
                              }
                           }
                        }
                        addr138:
                        _loc4_++;
                        if(!(_loc6_ || _loc3_))
                        {
                           break;
                        }
                        continue loop0;
                     }
                     addr102:
                     if(§§pop() + §§pop() < this._data.rewards.length)
                     {
                        if(!_loc5_)
                        {
                           §§goto(addr112);
                           §§push(this._data);
                        }
                        §§goto(addr138);
                     }
                     §§goto(addr135);
                  }
                  §§push(this._baseCount);
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§goto(addr102);
                     (this._component.itemList.dataProvider as ArrayCollection).refresh();
                  }
               }
               return;
            }
         }
      }
      
      private function handleSkip(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            param1.stopPropagation();
         }
         var _loc2_:int = 0;
         while(true)
         {
            if(_loc2_ >= this._data.rewards.length)
            {
               if(_loc4_)
               {
                  §§push(this._component);
                  if(_loc4_)
                  {
                     (§§pop().itemList.dataProvider as ArrayCollection).refresh();
                     if(!_loc3_)
                     {
                        §§push(this._spawnAnimationStopDelay);
                        if(_loc4_)
                        {
                           if(§§pop())
                           {
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(this._spawnAnimationStopDelay);
                              }
                           }
                           break;
                        }
                        §§pop().kill();
                        if(!_loc3_)
                        {
                           break;
                        }
                        addr126:
                        this._component.ShowBuyButton();
                        return;
                        addr124:
                     }
                     addr106:
                     §§push(this._component);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                     }
                     §§goto(addr126);
                  }
                  §§pop().enableScrolling(true);
                  if(_loc4_ || Boolean(param1))
                  {
                     §§goto(addr124);
                  }
                  §§goto(addr126);
               }
               break;
            }
            this._data.rewards[_loc2_].animationDelay = -2;
            if(_loc4_)
            {
               _loc2_++;
               if(_loc3_ && Boolean(_loc2_))
               {
                  break;
               }
            }
         }
         §§push(this._pageScrollDelay);
         if(!(_loc3_ && Boolean(param1)))
         {
            if(§§pop())
            {
               if(!_loc3_)
               {
                  §§push(this._pageScrollDelay);
               }
               §§goto(addr126);
            }
            §§goto(addr106);
         }
         §§pop().kill();
         if(!_loc3_)
         {
            §§goto(addr106);
         }
         §§goto(addr126);
      }
      
      private function removeListeners() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._component);
            if(_loc2_ || _loc2_)
            {
               §§push(ImprovementStoreDataGrid.BUY_PACK);
               if(_loc2_ || _loc2_)
               {
                  §§pop().removeEventListener(§§pop(),this.handleBuy);
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(this._component);
                     if(_loc2_)
                     {
                        §§push(ImprovementStoreDataGrid.OPEN_CURRENCY_REAL);
                        if(_loc1_)
                        {
                        }
                        §§goto(addr113);
                     }
                  }
               }
               §§pop().removeEventListener(§§pop(),this.handleOpenTreasury);
               if(_loc2_ || Boolean(this))
               {
                  §§push(this._component);
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr111:
                  addr113:
                  §§pop().removeEventListener(§§pop(),this.handleSkip);
                  return;
                  §§push(ImprovementStoreAnimationGrid.SKIP_ANIMATION);
               }
               §§goto(addr113);
            }
            §§push(ImprovementStoreDataGrid.OPEN_CURRENCY_VIRTUAL);
            if(_loc2_ || Boolean(this))
            {
               §§pop().removeEventListener(§§pop(),this.handleOpenTreasury);
               if(_loc1_ && _loc1_)
               {
               }
            }
            §§goto(addr113);
         }
         §§goto(addr111);
         §§push(this._component);
      }
      
      private function nextAnimationStep() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:String = this.ANIMATIONSTEPS[this._nextAnimationStep];
         if(!_loc4_)
         {
            var _loc2_:* = this;
            §§push(_loc2_._nextAnimationStep);
            if(_loc5_)
            {
               §§push(§§pop() + 1);
            }
            var _loc3_:* = §§pop();
            if(_loc5_ || Boolean(_loc1_))
            {
               _loc2_._nextAnimationStep = _loc3_;
            }
         }
         _loc2_ = _loc1_;
         if(!(_loc4_ && Boolean(_loc1_)))
         {
            §§push(START);
            if(!(_loc4_ && Boolean(_loc1_)))
            {
               §§push(_loc2_);
               if(_loc5_ || Boolean(_loc2_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc5_ || Boolean(this)))
                     {
                        addr230:
                        §§push(1);
                        if(_loc4_)
                        {
                           addr265:
                        }
                     }
                  }
                  else
                  {
                     §§push(ANIMATION);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(_loc2_);
                        if(_loc5_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§goto(addr230);
                              }
                              else
                              {
                                 addr250:
                                 §§push(2);
                                 if(_loc4_ && Boolean(this))
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(SPAWN);
                              if(!_loc4_)
                              {
                                 §§push(_loc2_);
                                 if(_loc5_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc5_)
                                       {
                                          §§goto(addr250);
                                       }
                                    }
                                    else
                                    {
                                       §§push(IDLE);
                                    }
                                    addr262:
                                    §§push(3);
                                    if(!_loc4_)
                                    {
                                       §§goto(addr265);
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr270);
               }
               §§goto(addr261);
            }
            addr261:
            if(§§pop() === §§pop())
            {
               §§goto(addr262);
            }
            else
            {
               §§push(4);
            }
            addr270:
            loop0:
            while(true)
            {
               switch(§§pop())
               {
                  case 0:
                     this._improvementAnimationDelay = TweenLite.delayedCall(animationDelay,this.showImprovementpackAnimation);
                     if(!_loc4_)
                     {
                        §§push(this._component);
                        if(!_loc4_)
                        {
                           §§push(false);
                           if(_loc5_)
                           {
                              §§pop().enableScrolling(§§pop());
                              if(!_loc5_)
                              {
                                 addr158:
                                 break loop0;
                              }
                           }
                        }
                        else
                        {
                           addr162:
                           §§push(true);
                        }
                        §§pop().enableScrolling(§§pop());
                        if(!_loc4_)
                        {
                           this._nextAnimationStep = 0;
                           if(_loc5_)
                           {
                              break;
                           }
                        }
                     }
                     break loop0;
                  case 1:
                     this._improvementAnimationDelay = TweenLite.delayedCall(animationDuration,this.stopImprovementpackAnimation);
                     if(!(_loc4_ && _loc3_))
                     {
                        break loop0;
                     }
                     addr139:
                     §§goto(addr158);
                     break;
                  case 2:
                     this._currentPage = 0;
                     if(_loc5_)
                     {
                        this.showPage(this._currentPage);
                        if(_loc5_)
                        {
                        }
                        §§goto(addr139);
                     }
                     §§push(this._baseCount);
                     if(_loc5_ || Boolean(this))
                     {
                        if(§§pop() > 3)
                        {
                           if(_loc5_)
                           {
                              §§push(this);
                              §§push(TweenLite);
                              §§push(6 * spawnDelay);
                              if(!_loc4_)
                              {
                                 §§push(spawnDuration);
                                 if(_loc5_ || _loc3_)
                                 {
                                    §§push(§§pop() + §§pop());
                                    if(_loc5_)
                                    {
                                    }
                                    addr133:
                                    §§pop()._pageScrollDelay = §§pop().delayedCall(§§pop(),this.scrollToNextPage);
                                    if(!_loc5_)
                                    {
                                       break;
                                    }
                                 }
                                 addr125:
                                 §§goto(addr133);
                                 §§push(§§pop() + §§pop());
                              }
                              §§goto(addr125);
                              §§push(scrollDelay);
                           }
                           §§goto(addr139);
                        }
                        else
                        {
                           §§push(this);
                           §§push(TweenLite);
                           §§push(this._data.rewards.length * spawnDelay);
                           if(_loc5_)
                           {
                              §§push(§§pop() + spawnDuration);
                           }
                           §§pop()._spawnAnimationStopDelay = §§pop().delayedCall(§§pop(),this.stopSpawnAimation);
                           if(_loc4_)
                           {
                              break;
                           }
                        }
                        §§goto(addr158);
                     }
                     continue;
                  case 3:
                     §§goto(addr162);
                     §§push(this._component);
               }
               break;
            }
            return;
            §§push(_loc2_);
         }
         §§push(0);
         if(_loc5_)
         {
         }
         §§goto(addr270);
      }
      
      private function showImprovementpackAnimation() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._improvementAnimationDelay.kill();
            if(_loc1_ && _loc2_)
            {
            }
            §§goto(addr40);
         }
         this._component.startItemAnimation();
         if(!_loc1_)
         {
            this.nextAnimationStep();
         }
         addr40:
      }
      
      private function stopImprovementpackAnimation() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this._component.RemoveItemAnimation(null);
            if(_loc1_)
            {
            }
            §§goto(addr28);
         }
         this.nextAnimationStep();
         addr28:
      }
      
      private function stopSpawnAimation() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.nextAnimationStep();
         }
      }
      
      public function get container() : IngameStoreBook
      {
         return super.viewComponent as IngameStoreBook;
      }
      
      override public function onRemove() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.onRemove();
            if(_loc2_)
            {
               this.removeListeners();
               if(_loc1_)
               {
               }
               addr68:
               §§push(this.container);
               if(_loc2_)
               {
                  §§push(§§pop().contentGroup);
                  if(!_loc1_)
                  {
                     addr84:
                     addr85:
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                     }
                     §§goto(addr98);
                  }
                  addr88:
                  §§pop();
                  if(_loc2_)
                  {
                     addr93:
                     addr98:
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                     }
                     return;
                     §§push(this._component.parent == this.container.contentGroup);
                  }
               }
               §§pop().contentGroup.removeElement(this._component);
               §§goto(addr98);
            }
            §§push(this._component);
            if(!(_loc1_ && Boolean(this)))
            {
               §§push(§§pop());
               if(!(_loc1_ && _loc1_))
               {
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(!(_loc1_ && _loc2_))
                           {
                              §§goto(addr68);
                           }
                        }
                     }
                     §§goto(addr84);
                  }
                  §§goto(addr85);
               }
               §§goto(addr88);
            }
            §§goto(addr93);
         }
         §§goto(addr68);
         §§push(this.container);
      }
      
      private function checkResources() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = false;
         var _loc2_:PlayerResourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         if(_loc4_ || _loc1_)
         {
            addr83:
            if(this._data.boosterpackVo.currencyType == ServerResConst.RESOURCE_REALCURRENCY)
            {
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr98);
            }
            else
            {
               §§push(_loc2_.ingameCurrency);
            }
            _loc1_ = §§pop() >= Math.abs(this._data.boosterpackVo.defaultCostAmount);
            if(_loc4_ || _loc1_)
            {
            }
            §§goto(addr98);
         }
         §§push(_loc2_.realCurrency);
         if(!_loc3_)
         {
            §§push(§§pop() >= Math.abs(this._data.boosterpackVo.defaultCostAmount));
            if(_loc4_ || _loc3_)
            {
               _loc1_ = §§pop();
               if(_loc4_)
               {
                  §§goto(addr98);
               }
            }
            addr98:
            this._component.hasEnoughResources(_loc1_);
            return;
         }
         §§goto(addr83);
         §§goto(addr83);
      }
      
      private function scrollToNextPage() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(this._component);
            if(_loc4_ || Boolean(this))
            {
               §§pop().scrollToNextPage();
               §§goto(addr180);
            }
            if(§§pop().hasNextPage)
            {
               if(!_loc3_)
               {
                  §§goto(addr72);
               }
            }
            else
            {
               §§push(this);
               §§push(TweenLite);
               §§push(scrollDuration);
               if(_loc4_ || Boolean(_loc1_))
               {
                  §§push(§§pop() * 2);
                  if(_loc4_)
                  {
                  }
                  addr176:
                  §§pop()._spawnAnimationStopDelay = §§pop().delayedCall(§§pop(),this.stopSpawnAimation);
               }
               §§push(spawnDelay);
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§pop() * 6);
                  if(!(_loc3_ && _loc2_))
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc4_)
                     {
                        §§push(spawnDuration);
                     }
                     §§goto(addr176);
                  }
               }
               §§goto(addr176);
               §§push(§§pop() + §§pop());
            }
            §§goto(addr180);
         }
         addr180:
         if(_loc4_)
         {
            var _loc1_:* = this;
            §§push(_loc1_._currentPage);
            if(_loc4_)
            {
               §§push(§§pop() + 1);
            }
            var _loc2_:* = §§pop();
            if(!(_loc3_ && _loc3_))
            {
               _loc1_._currentPage = _loc2_;
            }
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               this.showPage(this._currentPage);
               if(_loc3_ && _loc3_)
               {
               }
               addr72:
               §§push(this);
               §§push(TweenLite);
               §§push(scrollDuration);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§pop() * 2);
                  if(!_loc3_)
                  {
                     §§push(spawnDelay);
                     if(_loc4_ || _loc2_)
                     {
                        addr121:
                        §§push(§§pop() * 6);
                        if(_loc4_)
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc4_ || _loc2_)
                           {
                           }
                           addr124:
                           §§push(scrollDelay);
                        }
                        §§push(§§pop() + §§pop());
                        if(!_loc3_)
                        {
                           §§goto(addr124);
                        }
                        addr126:
                        §§pop()._pageScrollDelay = §§pop().delayedCall(§§pop(),this.scrollToNextPage);
                        if(_loc4_)
                        {
                        }
                     }
                     addr125:
                     §§goto(addr126);
                     §§push(§§pop() + §§pop());
                  }
               }
               §§push(spawnDuration);
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr121);
               }
               §§goto(addr125);
            }
            §§push(this._component);
         }
      }
      
      private function component_ITEM_OUTHandler(param1:ImprovementStoreItemRendererEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            sendNotification(ApplicationNotificationConstants.HIDE_UI_INFOLAYER);
         }
      }
      
      private function component_ITEM_OVERHandler(param1:ImprovementStoreItemRendererEvent) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         §§push(ImprovementStoreRewardSkinClass.calculateRequestColumnCount(this._data.rewards.length));
         if(!(_loc7_ && Boolean(param1)))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(_loc6_)
         {
            if(param1.elementIndex >= _loc2_)
            {
               §§push(LINEID_1);
               if(_loc6_ || _loc3_)
               {
                  addr57:
                  §§push(§§pop());
                  if(_loc6_)
                  {
                  }
                  §§goto(addr61);
               }
            }
            addr60:
            addr61:
            var _loc3_:* = §§pop();
            §§push(param1.selectedConfigID);
            if(!_loc7_)
            {
               §§push(§§pop());
            }
            var _loc4_:* = §§pop();
            var _loc5_:Point = param1.target.localToGlobal(new Point());
            _loc5_.x += param1.target.width / 2;
            if(!(_loc7_ && _loc2_))
            {
               sendNotification(ApplicationNotificationConstants.SHOW_IMPROVEMENT_IN_UI_INFOLAYER,{
                  "cid":_loc4_,
                  "lineId":_loc3_,
                  "pt":_loc5_
               },NAME);
            }
            return;
            §§push(§§pop());
         }
         §§push(LINEID_0);
         if(!_loc7_)
         {
            §§push(§§pop());
            if(_loc7_)
            {
            }
            §§goto(addr60);
         }
         else
         {
            §§goto(addr57);
         }
      }
   }
}

