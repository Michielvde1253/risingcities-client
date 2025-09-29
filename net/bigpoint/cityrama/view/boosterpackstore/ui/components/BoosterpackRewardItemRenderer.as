package net.bigpoint.cityrama.view.boosterpackstore.ui.components
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Bounce;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.view.common.components.RewardItemComponent;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import spark.components.Group;
   import spark.components.supportClasses.ItemRenderer;
   
   public class BoosterpackRewardItemRenderer extends ItemRenderer implements IStateClient2
   {
      public static const PUSH_EMITTER_FOR_REWARD_ITEM:String = "PUSH_EMITTER_FOR_REWARD_ITEM";
      
      public static const PUSH_EMITTER_FOR_FACTOR:String = "PUSH_EMITTER_FOR_FACTOR";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         PUSH_EMITTER_FOR_REWARD_ITEM = "PUSH_EMITTER_FOR_REWARD_ITEM";
         if(_loc1_ || BoosterpackRewardItemRenderer)
         {
            PUSH_EMITTER_FOR_FACTOR = "PUSH_EMITTER_FOR_FACTOR";
         }
      }
      
      private var _3059471comp:RewardItemComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dataDirty:Boolean;
      
      private var _compdata:RewardItemComponentVo;
      
      public function BoosterpackRewardItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!(_loc2_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
               {
                  this.autoDrawBackground = false;
                  if(_loc1_ || _loc2_)
                  {
                     this.mxmlContent = [this._BoosterpackRewardItemRenderer_Group1_c()];
                     if(!(_loc2_ && _loc1_))
                     {
                        this.currentState = "normal";
                        if(!_loc2_)
                        {
                           this.addEventListener("creationComplete",this.___BoosterpackRewardItemRenderer_ItemRenderer1_creationComplete);
                           if(_loc2_)
                           {
                           }
                        }
                        addr91:
                        this.addEventListener("rollOut",this.___BoosterpackRewardItemRenderer_ItemRenderer1_rollOut);
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
                  §§goto(addr134);
               }
               this.addEventListener("rollOver",this.___BoosterpackRewardItemRenderer_ItemRenderer1_rollOver);
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr91);
               }
               §§goto(addr134);
            }
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"hovered",
            "overrides":[]
         }),new State({
            "name":"selected",
            "overrides":[]
         })];
         addr134:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            super.data = param1;
            if(_loc2_ || _loc3_)
            {
               this._compdata = param1 as RewardItemComponentVo;
               if(!_loc3_)
               {
                  this._dataDirty = true;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               invalidateProperties();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.commitProperties();
            if(_loc2_)
            {
            }
            §§goto(addr47);
         }
         if(this._dataDirty)
         {
            if(_loc2_ || _loc1_)
            {
               this._dataDirty = false;
               if(_loc1_)
               {
               }
            }
            §§goto(addr47);
         }
         addr47:
         this.comp.data = this._compdata;
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            §§push(this._compdata);
            if(!_loc2_)
            {
               §§push(§§pop() == null);
               if(_loc3_)
               {
                  §§push(!§§pop());
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr67);
               }
               if(§§pop())
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§pop();
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr85);
                  }
                  addr66:
                  §§push(§§pop());
               }
               §§goto(addr67);
            }
            §§goto(addr63);
         }
         addr63:
         §§push(§§pop().showCreationAnimation);
         if(!_loc2_)
         {
            §§goto(addr66);
         }
         addr67:
         if(§§pop())
         {
            if(!_loc2_)
            {
               dispatchEvent(new Event(PUSH_EMITTER_FOR_REWARD_ITEM,true));
               if(!_loc2_)
               {
                  addr85:
                  TweenMax.from(this.comp,0.8,{
                     "delay":0.1,
                     "scaleX":0.2,
                     "scaleY":0.2,
                     "ease":Bounce.easeOut,
                     "onComplete":this.handleCompleteAnim
                  });
               }
            }
         }
         this._compdata;
      }
      
      private function handleCompleteAnim() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._compdata);
            if(_loc2_)
            {
               §§goto(addr93);
            }
            §§goto(addr79);
            §§push(§§pop().bonusFactor > 1);
         }
         dispatchEvent(new Event(PUSH_EMITTER_FOR_FACTOR,true));
         addr93:
         if(§§pop())
         {
            if(!(_loc1_ && _loc2_))
            {
               §§push(this._compdata);
               if(!_loc1_)
               {
                  §§push(§§pop().showCreationAnimation);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(§§pop());
                     if(_loc2_ || _loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr79:
                     if(§§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  §§pop();
                  if(_loc2_)
                  {
                     §§push(this._compdata);
                  }
               }
            }
         }
      }
      
      public function get rewardOrderId() : uint
      {
         return this._compdata.orderId;
      }
      
      public function get bonusFactor() : uint
      {
         return this._compdata.bonusFactor;
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,this._compdata.type,this._compdata.configId));
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER));
         }
      }
      
      private function _BoosterpackRewardItemRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.width = 112;
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         _loc1_.height = 160;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._BoosterpackRewardItemRenderer_RewardItemComponent1_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BoosterpackRewardItemRenderer_RewardItemComponent1_i() : RewardItemComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RewardItemComponent = new RewardItemComponent();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.verticalCenter = 0;
         if(_loc3_)
         {
            _loc1_.id = "comp";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr59);
                  }
                  addr59:
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(this))
                  {
                     addr69:
                     this.comp = _loc1_;
                     if(_loc3_)
                     {
                        BindingManager.executeBindings(this,"comp",this.comp);
                     }
                  }
                  return _loc1_;
               }
            }
         }
         §§goto(addr69);
      }
      
      public function ___BoosterpackRewardItemRenderer_ItemRenderer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      public function ___BoosterpackRewardItemRenderer_ItemRenderer1_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.rollOverHandler(param1);
         }
      }
      
      public function ___BoosterpackRewardItemRenderer_ItemRenderer1_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.rollOutHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get comp() : RewardItemComponent
      {
         return this._3059471comp;
      }
      
      public function set comp(param1:RewardItemComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3059471comp;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._3059471comp = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"comp",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
   }
}

