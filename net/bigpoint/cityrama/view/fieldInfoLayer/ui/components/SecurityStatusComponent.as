package net.bigpoint.cityrama.view.fieldInfoLayer.ui.components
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
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.field.fieldInfoLayer.vo.SecurityStatusComponentVo;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins.SecurityStatusCheckSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.List;
   
   public class SecurityStatusComponent extends Group
   {
      private var _807992318securityList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean;
      
      private var _data:Vector.<SecurityStatusComponentVo>;
      
      public function SecurityStatusComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr45);
         }
         mx_internal::_document = this;
         if(_loc1_ || Boolean(this))
         {
            this.mxmlContent = [this._SecurityStatusComponent_List1_i()];
         }
         addr45:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && _loc2_))
            {
               addr42:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      public function set data(param1:Vector.<SecurityStatusComponentVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!_loc2_)
               {
                  this._data = param1;
                  if(_loc2_ && Boolean(param1))
                  {
                  }
               }
               addr63:
               invalidateProperties();
            }
            §§goto(addr65);
         }
         this._isDirty = true;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr63);
         }
         addr65:
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:ArrayCollection = null;
         var _loc2_:SecurityStatusComponentVo = null;
         if(!_loc6_)
         {
            super.commitProperties();
            if(_loc5_ || Boolean(_loc2_))
            {
               §§push(Boolean(this._data));
               if(!(_loc6_ && Boolean(this)))
               {
                  §§goto(addr62);
               }
               §§pop();
               if(_loc6_)
               {
               }
            }
            §§push(this._isDirty);
            if(!(_loc6_ && Boolean(this)))
            {
               §§goto(addr61);
            }
            §§goto(addr62);
         }
         _loc1_ = new ArrayCollection();
         if(!_loc6_)
         {
            if(this._data.length > 1)
            {
               if(_loc5_ || Boolean(_loc2_))
               {
                  this._data[this._data.length - 1].lastInList = true;
                  if(_loc5_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            else
            {
               this._data[0].lastInList = true;
            }
         }
         for each(_loc2_ in this._data)
         {
            if(_loc5_ || Boolean(_loc1_))
            {
               _loc1_.addItem(_loc2_);
            }
         }
         if(!(_loc6_ && Boolean(_loc1_)))
         {
            this.securityList.dataProvider = _loc1_;
         }
         addr62:
         if(§§pop())
         {
            if(_loc6_ && Boolean(_loc2_))
            {
            }
            addr61:
            §§push(§§pop());
         }
         if(!§§pop())
         {
         }
      }
      
      private function _SecurityStatusComponent_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.itemRenderer = this._SecurityStatusComponent_ClassFactory1_c();
                  if(_loc3_)
                  {
                  }
                  addr90:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     addr95:
                     this.securityList = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr106);
               }
               _loc1_.setStyle("skinClass",SecurityStatusCheckSkin);
               if(_loc2_)
               {
               }
               addr106:
               return _loc1_;
            }
            _loc1_.id = "securityList";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr90);
                  }
               }
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"securityList",this.securityList);
         §§goto(addr90);
      }
      
      private function _SecurityStatusComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc3_)
         {
            _loc1_.generator = SecurityStatusCheckItemRenderer;
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get securityList() : List
      {
         return this._807992318securityList;
      }
      
      public function set securityList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._807992318securityList;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityList",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._807992318securityList = param1;
         if(!_loc4_)
         {
            §§goto(addr53);
         }
         addr72:
      }
   }
}

