package net.bigpoint.cityrama.view.miniLayer.ui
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
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.styles.*;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.model.assistants.vo.PatrolOptionVo;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.miniLayer.components.PatrolOptionsItemRenderer;
   import net.bigpoint.cityrama.view.miniLayer.components.skins.PatrolOptionsSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class PatrolMiniLayer extends MiniLayerWindow
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || PatrolMiniLayer)
      {
         _skinParts = {
            "moveArea":false,
            "sparkle":false,
            "closeButton":false,
            "controlBarGroup":false,
            "attentionSign":false,
            "contentGroup":false,
            "titleDisplay":false
         };
      }
      
      private var _800887486flavourText:LocaLabel;
      
      private var _273241018mainGroup:VGroup;
      
      private var _1184756046patrolOptions:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:Vector.<PatrolOptionVo>;
      
      private var _isDirty:Boolean;
      
      public function PatrolMiniLayer()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(_loc1_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ && _loc2_)
               {
               }
            }
            this.width = 540;
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr82);
         }
         this.height = 313;
         if(!_loc2_)
         {
            this.showAttentionSign = false;
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr82);
            }
         }
         addr82:
         this.mxmlContentFactory = new DeferredInstanceFromFunction(this._PatrolMiniLayer_Array1_c);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr42);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_ || Boolean(this))
            {
               addr42:
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:* = null;
         var _loc2_:ArrayCollection = null;
         var _loc3_:PatrolOptionVo = null;
         if(_loc6_)
         {
            super.commitProperties();
            if(_loc6_ || Boolean(this))
            {
               §§push(Boolean(this._data));
               if(!_loc7_)
               {
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(this)))
                     {
                        §§pop();
                        if(_loc6_)
                        {
                        }
                        §§goto(addr143);
                     }
                  }
                  addr55:
                  if(§§pop())
                  {
                     if(!(_loc7_ && Boolean(this)))
                     {
                        this._isDirty = false;
                        if(_loc6_)
                        {
                           title = ResourceManager.getInstance().getString(String("rcl.miniLayer.streetPatrol"),String("rcl.miniLayer.streetPatrol.name.capital"));
                           if(_loc7_ && Boolean(this))
                           {
                           }
                           addr113:
                           this.flavourText.text = StringUtil.substitute(_loc1_,this._data[0].runtimeHours);
                           if(_loc6_ || Boolean(_loc1_))
                           {
                           }
                           addr143:
                           this._data.sort(this.sortByRate);
                           §§goto(addr148);
                        }
                        addr148:
                        _loc2_ = new ArrayCollection();
                        for each(_loc3_ in this._data)
                        {
                           if(!(_loc7_ && Boolean(_loc3_)))
                           {
                              _loc2_.addItem(_loc3_);
                           }
                        }
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           this.patrolOptions.dataProvider = _loc2_;
                        }
                        return;
                     }
                     addr131:
                     if(this._data.length > 0)
                     {
                        if(_loc7_ && Boolean(_loc2_))
                        {
                        }
                        §§goto(addr143);
                     }
                  }
                  §§goto(addr143);
               }
               addr54:
               §§goto(addr55);
               §§push(§§pop());
            }
            §§push(ResourceManager.getInstance().getString(String("rcl.miniLayer.streetPatrol"),String("rcl.miniLayer.streetPatrol.flavour")));
            if(!(_loc7_ && Boolean(_loc1_)))
            {
               §§push(§§pop());
            }
            _loc1_ = §§pop();
            if(_loc6_)
            {
               §§goto(addr113);
            }
            §§goto(addr131);
         }
         §§push(this._isDirty);
         if(!_loc7_)
         {
            §§goto(addr54);
         }
         §§goto(addr55);
      }
      
      private function sortByRate(param1:PatrolOptionVo, param2:PatrolOptionVo) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§push(param1.rate);
            if(_loc4_)
            {
               addr61:
               §§push(param2.rate);
               if(_loc4_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(-1);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr74);
                  }
                  addr73:
                  addr74:
                  return §§pop();
                  §§push(0);
               }
               if(§§pop() < §§pop())
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§push(1);
                     if(_loc4_)
                     {
                        return §§pop();
                     }
                  }
                  §§goto(addr74);
               }
               §§goto(addr73);
            }
            addr59:
            §§goto(addr61);
            §§push(param2.rate);
         }
         §§goto(addr59);
         §§push(param1.rate);
      }
      
      public function set data(param1:Vector.<PatrolOptionVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc3_ && _loc2_))
               {
                  this._data = param1;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr62:
               invalidateProperties();
            }
            §§goto(addr64);
         }
         this._isDirty = true;
         if(_loc2_)
         {
            §§goto(addr62);
         }
         addr64:
      }
      
      private function _PatrolMiniLayer_Array1_c() : Array
      {
         return [this._PatrolMiniLayer_VGroup1_i()];
      }
      
      private function _PatrolMiniLayer_VGroup1_i() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(!_loc2_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                        _loc1_.paddingTop = -20;
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.gap = -5;
                           if(_loc2_)
                           {
                           }
                           addr103:
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                        addr108:
                        this.mainGroup = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr119);
               }
               addr86:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     §§goto(addr103);
                  }
                  §§goto(addr119);
               }
               §§goto(addr108);
            }
            _loc1_.mxmlContent = [this._PatrolMiniLayer_HGroup1_c(),this._PatrolMiniLayer_List1_i()];
            if(!_loc2_)
            {
               _loc1_.id = "mainGroup";
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr86);
               }
               §§goto(addr119);
            }
            §§goto(addr108);
         }
         BindingManager.executeBindings(this,"mainGroup",this.mainGroup);
         addr119:
         return _loc1_;
      }
      
      private function _PatrolMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.height = 50;
         if(_loc2_ || _loc2_)
         {
            addr46:
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc3_)
            {
               addr56:
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._PatrolMiniLayer_LocaLabel1_i()];
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr56);
      }
      
      private function _PatrolMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 80;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc2_)
               {
               }
               §§goto(addr100);
            }
            §§goto(addr94);
         }
         _loc1_.maxDisplayedLines = 3;
         if(_loc3_)
         {
            _loc1_.id = "flavourText";
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr89:
               this.flavourText = _loc1_;
               if(!_loc2_)
               {
                  addr94:
                  BindingManager.executeBindings(this,"flavourText",this.flavourText);
                  §§goto(addr100);
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr89);
            }
         }
         addr100:
         return _loc1_;
      }
      
      private function _PatrolMiniLayer_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_)
         {
            _loc1_.itemRenderer = this._PatrolMiniLayer_ClassFactory1_c();
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr76);
         }
         _loc1_.setStyle("skinClass",PatrolOptionsSkin);
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.id = "patrolOptions";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     addr76:
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        addr86:
                        this.patrolOptions = _loc1_;
                        if(_loc3_)
                        {
                           addr91:
                           BindingManager.executeBindings(this,"patrolOptions",this.patrolOptions);
                        }
                     }
                     return _loc1_;
                  }
               }
            }
            §§goto(addr91);
         }
         §§goto(addr86);
      }
      
      private function _PatrolMiniLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = PatrolOptionsItemRenderer;
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._800887486flavourText = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainGroup() : VGroup
      {
         return this._273241018mainGroup;
      }
      
      public function set mainGroup(param1:VGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._273241018mainGroup;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainGroup",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._273241018mainGroup = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get patrolOptions() : List
      {
         return this._1184756046patrolOptions;
      }
      
      public function set patrolOptions(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1184756046patrolOptions;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1184756046patrolOptions = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"patrolOptions",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
   }
}

