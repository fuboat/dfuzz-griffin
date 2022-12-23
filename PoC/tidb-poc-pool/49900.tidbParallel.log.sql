select  
  subq_0.c2 as c0
from 
  (select  
          ref_1.student_id as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id3 as c3
        from 
          students3 as ref_0
            right join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
        where (1=1)) as subq_0
    left join (select  
          ref_5.student_id as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id2 as c2, 
          19 as c3, 
          ref_7.student_id4 as c4, 
          ref_2.ttt as c5
        from 
          students3 as ref_2
              left join students3 as ref_3
                right join students as ref_4
                on (((1<>1)) 
                    and (ref_3.ttt %
-- 1925729370
 ref_3.xxxxxxxx))
              on (ref_2.xxxxxxxx &
-- 1005838042
 ref_3.ttt)
            inner join students as ref_5
                inner join students as ref_6
                on ((null =
-- 536624635
 ref_5.student_id3) 
                    or (null =
-- 409140892
 null))
              inner join students3 as ref_7
              on ((1=1))
            on ((ref_3.ttt LIKE
-- 766840517
 ref_3.ttt) 
                or (ref_2.xxxxxxxx &
-- 1162528928
 ref_4.student_id3))
        where ref_7.ttt %
-- 1706439146
 DAYNAME
-- 1690106709
(
            ref_7.xxxxxxxx)) as subq_1
    on (subq_1.c5 AND
-- 831270587
 subq_1.c5)
where REPEAT
-- 458277758
(
    (select xxxxxxxx from students3)
      ,
    nullif(case when subq_1.c5 MOD
-- 1698949676
 coalesce(subq_1.c5,
            null) then COERCIBILITY
-- 114455422
(
          subq_1.c1) else COERCIBILITY
-- 114455422
(
          subq_1.c1) end
        ,
      coalesce(coalesce(SUBDATE
-- 271068701
(
            null,
            subq_1.c5),
          null),
        (select xxxxxxxx from students3)
          ))) ^
-- 370691142
 case when VALUES
-- 1814180105
(
        subq_1.c5) ^
-- 370691142
 LOCATE
-- 1068396297
(
        subq_1.c0,
        (select ttt from students3)
          ) then sin
-- 1243897858
(
      null) else sin
-- 1243897858
(
      null) end
    