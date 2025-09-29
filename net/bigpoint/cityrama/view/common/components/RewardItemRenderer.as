package net.bigpoint.cityrama.view.common.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.view.storageBook.ui.components.UIInfolayerDispatcherEvent;
   import spark.components.supportClasses.ItemRenderer;
   
   public class RewardItemRenderer extends ItemRenderer implements IStateClient2
   {
      private var _3059471comp:RewardItemComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dataDirty:Boolean;
      
      private var _compdata:RewardItemComponentVo;
      
      public function RewardItemRenderer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
               }
               §§goto(addr88);
            }
            this.autoDrawBackground = false;
            if(_loc1_)
            {
            }
            §§goto(addr52);
         }
         this.mxmlContent = [this._RewardItemRenderer_RewardItemComponent1_i()];
         if(_loc1_)
         {
            addr52:
            this.currentState = "normal";
            if(_loc1_)
            {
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
            }
            §§goto(addr88);
         }
         addr88:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr61);
            }
            this.__moduleFactoryInitialized = true;
            addr61:
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.data = param1;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr37);
         }
         this._dataDirty = true;
         if(!_loc3_)
         {
            §§goto(addr37);
         }
         addr37:
         invalidateProperties();
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.commitProperties();
            if(_loc1_)
            {
            }
            §§goto(addr36);
         }
         if(this._dataDirty)
         {
            if(_loc1_)
            {
               §§goto(addr36);
            }
            §§goto(addr41);
         }
         addr36:
         this._dataDirty = false;
         if(_loc1_)
         {
            addr41:
            this.comp.data = super.data as RewardItemComponentVo;
         }
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.SHOW_UI_INFOLAYER,data.type,data.configId));
         }
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            dispatchEvent(new UIInfolayerDispatcherEvent(UIInfolayerDispatcherEvent.HIDE_UI_INFOLAYER));
         }
      }
      
      private function _RewardItemRenderer_RewardItemComponent1_i() : RewardItemComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RewardItemComponent = new RewardItemComponent();
         if(!_loc3_)
         {
            _loc1_.addEventListener("rollOver",this.__comp_rollOver);
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.addEventListener("rollOut",this.__comp_rollOut);
               if(_loc2_)
               {
                  _loc1_.id = "comp";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr88);
                     }
                     §§goto(addr72);
                  }
               }
            }
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr72:
            this.comp = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               BindingManager.executeBindings(this,"comp",this.comp);
            }
            §§goto(addr88);
         }
         addr88:
         return _loc1_;
      }
      
      public function __comp_rollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.rollOverHandler(param1);
         }
      }
      
      public function __comp_rollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3059471comp;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._3059471comp = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"comp",_loc2_,param1));
            }
         }
         addr68:
      }
   }
}

