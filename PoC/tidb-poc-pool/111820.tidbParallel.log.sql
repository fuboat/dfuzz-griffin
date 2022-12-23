select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  case when subq_0.c0 ^
-- 1005742111
 null then subq_0.c0 else subq_0.c0 end
     as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_4.student_id4 as c1
      from 
        students3 as ref_0
            left join students3 as ref_1
                right join students as ref_2
                on (((((((1<>1)) 
                            or ((select student_id2 from students)
                                 is not NULL)) 
                          and (ref_1.xxxxxxxx XOR
-- 2045156839
 ref_2.student_id)) 
                        or ((1<>1))) 
                      or ((1<>1))) 
                    or ((ref_1.xxxxxxxx is not NULL) 
                      and (ref_1.ttt /
-- 439515583
 ref_1.xxxxxxxx)))
              inner join students3 as ref_3
              on ((1=1))
            on (ref_2.student_id3 OR
-- 1684062223
 ref_2.student_id2)
          right join students3 as ref_4
          on (null =
-- 883843424
 ref_4.xxxxxxxx)
      where ref_1.student_id4 is NULL) as subq_0
where subq_0.c1 MOD
-- 1241691092
 nullif(ASCII
-- 964508972
(
      SUBDATE
-- 1677259595
(
        case when (subq_0.c1 OR
-- 1795272062
 (select ttt from students3)
                ) 
            or (subq_0.c0 |
-- 1555595984
 (select ttt from students3)
                ) then (select ttt from students3)
             else (select ttt from students3)
             end
          ,
        case when (select ttt from students3)
               >=
-- 1132033398
 (select ttt from students3)
               then LOG2
-- 1034178958
(
            6) else LOG2
-- 1034178958
(
            6) end
          )),
    VALUES
-- 1336236261
(
      subq_0.c0))