select  
  ref_1.student_id2 as c0, 
  71 as c1, 
  78 as c2, 
  ref_6.xxxxxxxx as c3
from 
  students as ref_0
    right join students as ref_1
          inner join students as ref_2
          on (((null LIKE
-- 842217685
 null) 
                or ((select xxxxxxxx from students3)
                     MOD
-- 2111866225
 null)) 
              and (ref_2.student_id2 /
-- 506059129
 null))
        inner join students as ref_3
            inner join students3 as ref_4
            on (ref_3.student_id2 %
-- 1639672320
 ref_4.ttt)
          left join students3 as ref_5
              inner join students3 as ref_6
              on (ref_5.ttt MOD
-- 1682613748
 ref_6.xxxxxxxx)
            inner join students as ref_7
            on ((ref_6.xxxxxxxx LIKE
-- 1870359979
 ref_6.xxxxxxxx) 
                and ((ref_5.xxxxxxxx =
-- 2110122439
 ref_6.ttt) 
                  and (ref_7.student_id2 is not NULL)))
          on ((1=1))
        on (ref_3.student_id3 <=
-- 207805037
 ref_7.student_id3)
      right join (select  
            ref_9.xxxxxxxx as c0, 
            ref_9.student_id4 as c1, 
            ref_8.student_id4 as c2
          from 
            students3 as ref_8
              inner join students3 as ref_9
              on ((1<>1))
          where ref_9.ttt <>
-- 1118791958
 null) as subq_0
      on (ref_5.xxxxxxxx ||
-- 1126737257
 ref_5.ttt)
    on (ref_0.student_id = ref_2.student_id )
where (select xxxxxxxx from students3)
     <=
-- 1023586319
 JSON_UNQUOTE
-- 1897234431
(
    case when ref_2.student_id2 is NULL then ref_6.xxxxxxxx else ref_6.xxxxxxxx end
      )