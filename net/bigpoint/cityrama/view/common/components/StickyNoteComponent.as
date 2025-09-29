package net.bigpoint.cityrama.view.common.components
{
   import spark.components.BorderContainer;
   import spark.components.Group;
   
   public class StickyNoteComponent extends BorderContainer
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         _skinParts = {
            "topTape":true,
            "bottomTape":true,
            "leftTape":true,
            "rightTape":true,
            "contentGroup":false
         };
      }
      
      private var _tapeTop:Boolean = false;
      
      private var _tapeBottom:Boolean = false;
      
      private var _tapeLeft:Boolean = false;
      
      private var _tapeRight:Boolean = false;
      
      private var _tapeTopChanged:Boolean = false;
      
      private var _tapeBottomChanged:Boolean = false;
      
      private var _tapeLeftChanged:Boolean = false;
      
      private var _tapeRightChanged:Boolean = false;
      
      public var topTape:Group;
      
      public var bottomTape:Group;
      
      public var leftTape:Group;
      
      public var rightTape:Group;
      
      public function StickyNoteComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr31);
         }
         setStyle("skinClass",this.getStyle("skinClass"));
         addr31:
      }
      
      override public function get styleName() : Object
      {
         return super.styleName;
      }
      
      override public function set styleName(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1 != super.styleName)
            {
               if(!_loc3_)
               {
                  super.styleName = param1;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr28);
         }
         invalidateDisplayList();
         addr28:
      }
      
      public function get tapeRight() : Boolean
      {
         return this._tapeRight;
      }
      
      public function set tapeRight(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1 != this._tapeRight)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr46);
         }
         this._tapeRightChanged = true;
         if(_loc3_)
         {
            this._tapeRight = param1;
            if(!_loc2_)
            {
               invalidateProperties();
            }
         }
         addr46:
      }
      
      public function get tapeLeft() : Boolean
      {
         return this._tapeLeft;
      }
      
      public function set tapeLeft(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 != this._tapeLeft)
            {
               if(_loc3_ || _loc3_)
               {
                  this._tapeLeftChanged = true;
                  if(_loc3_)
                  {
                  }
               }
               this._tapeLeft = param1;
               if(_loc3_)
               {
               }
            }
            §§goto(addr46);
         }
         invalidateProperties();
         addr46:
      }
      
      public function get tapeBottom() : Boolean
      {
         return this._tapeBottom;
      }
      
      public function set tapeBottom(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1 != this._tapeBottom)
            {
               if(_loc2_)
               {
                  this._tapeBottomChanged = true;
                  if(_loc2_)
                  {
                  }
               }
               addr38:
               invalidateProperties();
            }
            §§goto(addr40);
         }
         this._tapeBottom = param1;
         if(!_loc3_)
         {
            §§goto(addr38);
         }
         addr40:
      }
      
      public function get tapeTop() : Boolean
      {
         return this._tapeTop;
      }
      
      public function set tapeTop(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1 != this._tapeTop)
            {
               if(!_loc3_)
               {
                  this._tapeTopChanged = true;
                  if(_loc3_)
                  {
                  }
               }
               this._tapeTop = param1;
               if(_loc2_)
               {
               }
            }
            §§goto(addr40);
         }
         invalidateProperties();
         addr40:
      }
      
      override public function setCurrentState(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super.setCurrentState(param1,param2);
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._tapeTopChanged);
               if(!(_loc2_ && _loc1_))
               {
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                     }
                  }
                  addr52:
                  §§push(this._tapeBottomChanged);
                  if(_loc1_ || _loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                        §§goto(addr109);
                     }
                     addr92:
                     §§push(this._tapeLeftChanged);
                     if(_loc1_ || _loc2_)
                     {
                     }
                     §§goto(addr134);
                  }
               }
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     this._tapeLeftChanged = false;
                     if(!_loc2_)
                     {
                        §§goto(addr109);
                     }
                     §§goto(addr137);
                  }
               }
               §§goto(addr125);
            }
            this._tapeTopChanged = false;
            if(_loc1_)
            {
               this.topTape.visible = this._tapeTop;
               if(_loc1_)
               {
                  invalidateDisplayList();
                  if(_loc1_)
                  {
                     §§goto(addr52);
                  }
               }
               §§goto(addr92);
            }
            §§goto(addr134);
         }
         this._tapeBottomChanged = false;
         if(_loc1_ || Boolean(this))
         {
            this.bottomTape.visible = this._tapeBottom;
            if(_loc1_)
            {
               invalidateDisplayList();
               if(!_loc2_)
               {
                  §§goto(addr92);
               }
               §§goto(addr137);
            }
         }
         addr109:
         this.leftTape.visible = this._tapeLeft;
         if(!_loc2_)
         {
            invalidateDisplayList();
            if(_loc1_ || Boolean(this))
            {
               addr134:
               addr125:
               if(this._tapeRightChanged)
               {
                  if(!_loc2_)
                  {
                     addr137:
                     this._tapeRightChanged = false;
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr156);
            }
            this.rightTape.visible = this._tapeRight;
            if(_loc1_)
            {
            }
            §§goto(addr156);
         }
         invalidateDisplayList();
         addr156:
      }
   }
}

