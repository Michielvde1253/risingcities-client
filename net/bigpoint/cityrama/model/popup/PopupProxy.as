package net.bigpoint.cityrama.model.popup
{
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.model.popup.vo.PopupSettingsVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PopupProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "PopupProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "PopupProxy";
      }
      
      private var _modalCount:int = 0;
      
      private var _popupReferences:Dictionary;
      
      public function PopupProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            super(param1,param2);
            if(_loc4_ || _loc3_)
            {
            }
            §§goto(addr107);
         }
         this._popupReferences = new Dictionary(true);
         if(_loc4_)
         {
            this._popupReferences[PopupSettingsVo.MINI_POPUP] = new Vector.<PopupSettingsVo>();
            if(_loc4_)
            {
               this._popupReferences[PopupSettingsVo.PAPER_POPUP] = new Vector.<PopupSettingsVo>();
               if(_loc4_)
               {
               }
               addr91:
               this._popupReferences[PopupSettingsVo.STACK_POPUP] = new Vector.<PopupSettingsVo>();
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr107);
               }
            }
            this._popupReferences[PopupSettingsVo.FEATURE_POPUP] = new Vector.<PopupSettingsVo>();
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr91);
            }
            §§goto(addr107);
         }
         addr107:
         this._modalCount = 0;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.onRegister();
         }
      }
      
      public function getPopupSettings(param1:String) : PopupSettingsVo
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:PopupSettingsVo = null;
         var _loc3_:Vector.<PopupSettingsVo> = null;
         var _loc4_:* = 0;
         for each(_loc3_ in this._popupReferences)
         {
            if(!_loc8_)
            {
               §§push(0);
               if(!_loc8_)
               {
                  _loc4_ = §§pop();
                  if(!_loc7_)
                  {
                     continue;
                  }
               }
               loop1:
               while(§§pop() < _loc3_.length)
               {
                  _loc2_ = _loc3_[_loc4_];
                  if(!_loc8_)
                  {
                     if(_loc2_.mediatorName == param1)
                     {
                        if(!(_loc8_ && Boolean(this)))
                        {
                           return _loc2_;
                        }
                     }
                  }
                  _loc4_++;
                  while(true)
                  {
                     continue loop1;
                  }
               }
               continue;
            }
            §§goto(addr86);
         }
         return null;
      }
      
      public function addPopupSettings(param1:PopupSettingsVo) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = param1.type;
         if(!_loc4_)
         {
            §§goto(addr65);
         }
         §§push(0);
         if(_loc3_)
         {
         }
         addr65:
         if(PopupSettingsVo.STACK_POPUP !== _loc2_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               this.handleAddStackPopup(param1);
               if(_loc4_ && _loc3_)
               {
               }
               break;
            default:
               this.handleDefaultPopup(param1);
               if(_loc3_)
               {
                  break;
               }
         }
      }
      
      private function handleAddStackPopup(param1:PopupSettingsVo) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || _loc3_)
         {
            this._popupReferences[param1.type].push(param1);
            if(!_loc4_)
            {
               if(param1.modal)
               {
                  if(_loc5_ || _loc2_)
                  {
                  }
                  addr86:
                  facade.sendNotification(ApplicationNotificationConstants.POPUP_EXECUTE,param1);
               }
               addr76:
               if(this._popupReferences[param1.type].length == 1)
               {
                  if(!_loc4_)
                  {
                     §§goto(addr86);
                  }
               }
            }
            var _loc2_:* = this;
            §§push(_loc2_._modalCount);
            if(_loc5_)
            {
               §§push(§§pop() + 1);
            }
            var _loc3_:* = §§pop();
            if(!_loc4_)
            {
               _loc2_._modalCount = _loc3_;
            }
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr76);
            }
         }
      }
      
      private function handleDefaultPopup(param1:PopupSettingsVo) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            this._popupReferences[param1.type].push(param1);
            if(_loc4_ || _loc2_)
            {
               if(param1.modal)
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     var _loc2_:* = this;
                     §§push(_loc2_._modalCount);
                     if(_loc4_)
                     {
                        §§push(§§pop() + 1);
                     }
                     var _loc3_:* = §§pop();
                     if(_loc4_ || _loc3_)
                     {
                        _loc2_._modalCount = _loc3_;
                     }
                     if(_loc5_)
                     {
                     }
                  }
               }
            }
            §§goto(addr80);
         }
         facade.sendNotification(ApplicationNotificationConstants.POPUP_EXECUTE,param1);
         addr80:
      }
      
      public function removePopupSettings(param1:String) : PopupSettingsVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:PopupSettingsVo = this.getPopupSettingsVoByMediatorName(param1);
         if(!_loc4_)
         {
            if(!_loc2_)
            {
            }
            §§goto(addr87);
         }
         var _loc3_:* = _loc2_.type;
         if(!_loc4_)
         {
            §§goto(addr85);
         }
         §§push(0);
         if(_loc4_ && Boolean(param1))
         {
         }
         addr85:
         if(PopupSettingsVo.STACK_POPUP !== _loc3_)
         {
            §§push(1);
         }
         switch(§§pop())
         {
            case 0:
               this.removeStackPopup(_loc2_);
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               break;
            default:
               this.removeDefaultPopup(_loc2_);
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  break;
               }
         }
         addr87:
         return _loc2_;
      }
      
      private function removeStackPopup(param1:PopupSettingsVo) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(_loc7_ || _loc2_)
         {
            if(param1.modal)
            {
               if(_loc7_)
               {
                  var _loc4_:* = this;
                  §§push(_loc4_._modalCount);
                  if(!_loc6_)
                  {
                     §§push(§§pop() - 1);
                  }
                  var _loc5_:* = §§pop();
                  if(_loc7_ || _loc2_)
                  {
                     _loc4_._modalCount = _loc5_;
                  }
               }
            }
         }
         var _loc2_:Vector.<PopupSettingsVo> = this._popupReferences[param1.type];
         var _loc3_:int = int(_loc2_.indexOf(param1));
         if(!_loc6_)
         {
            §§push(_loc3_);
            if(!(_loc6_ && Boolean(this)))
            {
               §§push(-1);
               if(_loc7_ || Boolean(_loc2_))
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc7_)
                     {
                        throw new Error("Popup was not found in the stack");
                     }
                  }
               }
               §§goto(addr99);
            }
            addr98:
            addr99:
            if(§§pop() != §§pop())
            {
               if(_loc7_ || Boolean(param1))
               {
                  throw new Error("Popup is not the first popup in the stack");
               }
            }
            else
            {
               this._popupReferences[param1.type].shift();
               if(!(_loc6_ && Boolean(param1)))
               {
                  if(this._popupReferences[param1.type].length)
                  {
                     if(_loc6_)
                     {
                     }
                  }
               }
               facade.sendNotification(ApplicationNotificationConstants.POPUP_EXECUTE,this._popupReferences[param1.type][0]);
            }
            return;
            §§push(0);
         }
         §§goto(addr98);
         §§push(_loc3_);
      }
      
      private function removeDefaultPopup(param1:PopupSettingsVo) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         if(!_loc7_)
         {
            if(param1.modal)
            {
               if(_loc7_ && Boolean(param1))
               {
               }
            }
            §§goto(addr52);
         }
         var _loc4_:* = this;
         §§push(_loc4_._modalCount);
         if(!_loc7_)
         {
            §§push(§§pop() - 1);
         }
         var _loc5_:* = §§pop();
         if(_loc6_ || Boolean(param1))
         {
            _loc4_._modalCount = _loc5_;
         }
         addr52:
         var _loc2_:Vector.<PopupSettingsVo> = this._popupReferences[param1.type];
         var _loc3_:int = int(_loc2_.indexOf(param1));
         if(_loc6_ || Boolean(param1))
         {
            if(_loc3_ != -1)
            {
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  this._popupReferences[param1.type].splice(_loc3_,1);
               }
            }
         }
      }
      
      private function getPopupSettingsVoByMediatorName(param1:String) : PopupSettingsVo
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:PopupSettingsVo = null;
         var _loc3_:Vector.<PopupSettingsVo> = null;
         var _loc4_:* = 0;
         for each(_loc3_ in this._popupReferences)
         {
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               §§push(int(_loc3_.length - 1));
               if(!_loc7_)
               {
                  _loc4_ = §§pop();
                  if(!_loc8_)
                  {
                     continue;
                  }
                  while(true)
                  {
                     §§push(_loc4_);
                  }
                  addr99:
               }
               loop2:
               while(§§pop() >= 0)
               {
                  if(_loc3_[_loc4_].mediatorName == param1)
                  {
                     if(!(_loc8_ || Boolean(param1)))
                     {
                        break;
                     }
                  }
                  while(true)
                  {
                     §§push(_loc4_);
                     if(!_loc7_)
                     {
                        §§push(§§pop() - 1);
                        if(_loc7_)
                        {
                           continue loop2;
                        }
                     }
                     _loc4_ = §§pop();
                     if(_loc7_ && Boolean(_loc2_))
                     {
                        break loop2;
                     }
                     §§goto(addr99);
                  }
               }
               continue;
            }
            while(true)
            {
               _loc2_ = _loc3_[_loc4_];
               §§goto(addr85);
            }
         }
         return _loc2_;
      }
      
      public function isModalPopupOpened() : Boolean
      {
         return this._modalCount > 0;
      }
      
      public function get popupReferences() : Dictionary
      {
         return this._popupReferences;
      }
      
      public function get isPopupOpen() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:Vector.<PopupSettingsVo> = null;
         if(_loc4_)
         {
            §§push(this.isModalPopupOpened());
            if(_loc4_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc4_)
                  {
                     return true;
                  }
               }
            }
         }
         var _loc2_:int = 0;
         var _loc3_:* = this.popupReferences;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc5_)
               {
                  break;
               }
               §§push(Boolean(_loc1_));
               if(!_loc5_)
               {
                  if(§§pop())
                  {
                     if(!(_loc5_ && _loc3_))
                     {
                        §§pop();
                        if(_loc5_ && _loc3_)
                        {
                           continue;
                        }
                        §§push(Boolean(_loc1_.length));
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                     §§goto(addr101);
                  }
               }
               if(§§pop())
               {
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     break;
                  }
               }
            }
            return false;
         }
         addr101:
         true;
         return §§pop();
      }
   }
}

