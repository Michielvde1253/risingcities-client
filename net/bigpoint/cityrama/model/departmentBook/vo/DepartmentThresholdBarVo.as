package net.bigpoint.cityrama.model.departmentBook.vo
{
   import net.bigpoint.cityrama.model.server.vo.server.ConfigProfessionalAttributeThresholdDTO;
   
   public class DepartmentThresholdBarVo
   {
      public var currentValue:Number;
      
      public var previewValue:Number;
      
      public var maxRange:Number;
      
      public var thresholds:Vector.<ConfigProfessionalAttributeThresholdDTO>;
      
      public var showBubbles:Boolean = true;
      
      public var showPreview:Boolean = false;
      
      public var openBubbleTooltip:String;
      
      public var reachedBubbleTooltip:String;
      
      public function DepartmentThresholdBarVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!_loc1_)
            {
               this.thresholds = new Vector.<ConfigProfessionalAttributeThresholdDTO>();
               if(_loc2_)
               {
                  this.currentValue = 0;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            this.maxRange = 0;
         }
      }
      
      public function get percent() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this.maxRange);
            if(!_loc2_)
            {
               §§goto(addr53);
            }
            §§goto(addr50);
         }
         §§push(this.currentValue);
         if(_loc1_ || Boolean(this))
         {
            §§push(§§pop() / this.maxRange);
            if(_loc1_)
            {
            }
            §§goto(addr50);
         }
         §§push(§§pop());
         if(_loc1_)
         {
            addr50:
            §§goto(addr53);
         }
         addr53:
         if(§§pop() <= 0)
         {
            §§push(0);
         }
         return §§pop();
      }
      
      public function get previewPercent() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§goto(addr53);
         }
         §§push(this.previewValue);
         if(_loc1_)
         {
            §§push(§§pop() / this.maxRange);
            if(_loc2_)
            {
            }
            §§goto(addr50);
         }
         §§push(§§pop());
         if(_loc1_ || Boolean(this))
         {
            addr50:
            §§goto(addr53);
         }
         addr53:
         §§push(this.maxRange);
         if(_loc1_ || _loc1_)
         {
            if(§§pop() <= 0)
            {
               §§push(0);
            }
         }
         return §§pop();
      }
      
      public function get copy() : DepartmentThresholdBarVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:DepartmentThresholdBarVo = new DepartmentThresholdBarVo();
         if(!_loc4_)
         {
            _loc1_.currentValue = this.currentValue;
            if(_loc3_)
            {
               _loc1_.maxRange = this.maxRange;
               if(_loc3_)
               {
               }
            }
            §§goto(addr37);
         }
         _loc1_.thresholds = new Vector.<ConfigProfessionalAttributeThresholdDTO>();
         addr37:
         var _loc2_:int = 0;
         while(true)
         {
            if(_loc2_ >= this.thresholds.length)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr103:
               _loc1_.openBubbleTooltip = this.openBubbleTooltip;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.reachedBubbleTooltip = this.reachedBubbleTooltip;
               }
               break;
            }
            _loc1_.thresholds.push(this.thresholds[_loc2_].copy);
            if(!_loc4_)
            {
               _loc2_++;
               if(!_loc4_)
               {
                  continue;
               }
            }
            break;
            _loc1_.previewValue = this.previewValue;
            if(_loc3_)
            {
               _loc1_.showBubbles = this.showBubbles;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.showPreview = this.showPreview;
                  if(_loc3_)
                  {
                  }
                  break;
               }
            }
            §§goto(addr103);
         }
         return _loc1_;
      }
   }
}

