package net.bigpoint.cityrama.view.quest.ui.components
{
   import net.bigpoint.cityrama.model.detailViews.vo.QuestTaskVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class QuestTaskComponent extends SkinnableComponent
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || QuestTaskComponent)
      {
         _skinParts = {
            "headerText":true,
            "gfxIcon":true
         };
      }
      
      private var _data:QuestTaskVo;
      
      private var _dataIsDirty:Boolean;
      
      public var gfxIcon:BriskImageDynaLib;
      
      public var headerText:LocaLabel;
      
      public function QuestTaskComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      public function set data(param1:QuestTaskVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!_loc3_)
               {
                  this._dataIsDirty = true;
                  if(_loc3_)
                  {
                  }
               }
               invalidateProperties();
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr47);
         }
         this._data = param1;
         addr47:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               if(this._dataIsDirty)
               {
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               §§goto(addr107);
            }
            this._dataIsDirty = false;
            if(_loc2_)
            {
            }
            addr103:
            this.headerText.text = this._data.taskText;
            addr101:
            §§goto(addr107);
         }
         §§push(this.gfxIcon);
         if(!_loc1_)
         {
            if(§§pop())
            {
               if(_loc2_ || Boolean(this))
               {
                  §§push(this.gfxIcon);
               }
               §§goto(addr107);
            }
            addr94:
            §§push(this.headerText);
            if(_loc2_)
            {
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     §§goto(addr101);
                  }
               }
               §§goto(addr107);
            }
            §§goto(addr103);
         }
         §§push("task");
         if(!(_loc1_ && _loc2_))
         {
            §§push(§§pop() + this._data.gfxId.toString());
         }
         §§pop().dynaBmpSourceName = §§pop();
         if(_loc2_ || _loc2_)
         {
            §§goto(addr94);
         }
         addr107:
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            super.partAdded(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         if(this._data)
         {
            if(_loc3_)
            {
               if(param2 == this.gfxIcon)
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§goto(addr49);
                  }
                  §§goto(addr81);
               }
               else if(param2 == this.headerText)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr81);
                  }
               }
            }
         }
         addr49:
         §§push(this.gfxIcon);
         §§push("task");
         if(!_loc4_)
         {
            §§push(§§pop() + this._data.gfxId.toString());
         }
         §§pop().dynaBmpSourceName = §§pop();
         if(_loc4_)
         {
            addr81:
            this.headerText.text = this._data.taskText;
         }
      }
   }
}

