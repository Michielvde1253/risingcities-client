package net.bigpoint.cityrama.view.hud.ui.components
{
   import net.bigpoint.cityrama.model.menu.vo.IDropDownListItemVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import spark.components.DropDownList;
   import spark.events.IndexChangeEvent;
   
   public class DropDownListComponent extends DropDownList
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _skinParts = {
            "dropDown":false,
            "dataGroup":false,
            "dropIndicator":false,
            "icon":true,
            "labelDisplay":false,
            "scroller":false,
            "openButton":true
         };
      }
      
      private var _iconAdded:Boolean;
      
      public var icon:BriskImageDynaLib;
      
      private var _userselectedIndex:int;
      
      public function DropDownListComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            this.addEventListener(IndexChangeEvent.CHANGE,this.handleIndexChange);
            if(_loc1_)
            {
               super();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(Boolean(this.icon));
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr47);
            }
            §§pop();
            if(!_loc1_)
            {
               addr47:
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     if(selectedIndex == -1)
                     {
                        if(!(_loc1_ && _loc1_))
                        {
                           selectedIndex = this._userselectedIndex;
                           if(_loc1_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr80);
               }
               super.commitProperties();
               addr80:
               return;
               §§push(Boolean(dataProvider));
            }
            §§goto(addr80);
         }
         this.handleIndexChange(null);
         if(_loc2_)
         {
            §§goto(addr47);
         }
         §§goto(addr80);
      }
      
      private function handleIndexChange(param1:IndexChangeEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:DropDownList = this;
         var _loc3_:IDropDownListItemVo = _loc2_.dataProvider.getItemAt(_loc2_.selectedIndex) as IDropDownListItemVo;
         if(_loc4_ || Boolean(_loc3_))
         {
            §§push(this.icon);
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               §§push(_loc3_.dynaLibName);
               if(!(_loc5_ && Boolean(this)))
               {
                  §§pop().dynaLibName = §§pop();
                  if(!_loc5_)
                  {
                     this._userselectedIndex = selectedIndex;
                     if(_loc5_ && Boolean(_loc3_))
                     {
                     }
                     §§goto(addr84);
                  }
               }
               §§goto(addr81);
            }
            addr79:
            addr81:
            §§pop().dynaBmpSourceName = §§pop() + "_big";
            addr84:
            return;
            §§push(_loc3_.dynaImageName);
         }
         §§goto(addr79);
         §§push(this.icon);
      }
      
      public function set externelSelectedIndex(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:DropDownList = this;
         if(_loc4_ || _loc3_)
         {
            this._userselectedIndex = _loc2_.dataProvider.getItemIndex(param1);
            if(!_loc3_)
            {
               selectedIndex = -1;
               if(_loc4_ || Boolean(param1))
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            super.partAdded(param1,param2);
            if(!_loc4_)
            {
               if(param2 == this.icon)
               {
                  if(!_loc4_)
                  {
                     this._iconAdded = true;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr46);
            }
         }
         invalidateProperties();
         addr46:
      }
      
      public function get userselectedIndex() : int
      {
         return this._userselectedIndex;
      }
   }
}

