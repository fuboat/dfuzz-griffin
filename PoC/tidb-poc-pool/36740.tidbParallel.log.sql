select  
  ref_2.student_id2 as c0, 
  subq_1.c0 as c1, 
  power
-- 1659721992
(
    subq_2.c2,
    CHAR
-- 1670372305
(
      ref_6.xxxxxxxx,
      subq_2.c0)) as c2, 
  REPEAT
-- 2117923969
(
    ref_6.xxxxxxxx,
    nullif(subq_2.c0,
      null)) as c3, 
  ref_2.student_id as c4, 
  LAST_INSERT_ID
-- 1092771206
(
    subq_2.c0) as c5, 
  subq_1.c0 as c6, 
  case when subq_2.c2 *
-- 1713258270
 case when subq_2.c0 &
-- 1975960378
 subq_2.c0 then subq_0.c9 else subq_0.c9 end
         then case when (subq_2.c2 <=
-- 1529195746
 subq_2.c3) 
        or (subq_1.c0 is NULL) then ref_2.student_id else ref_2.student_id end
       else case when (subq_2.c2 <=
-- 1529195746
 subq_2.c3) 
        or (subq_1.c0 is NULL) then ref_2.student_id else ref_2.student_id end
       end
     as c7, 
  ref_6.student_id4 as c8, 
  ref_4.student_id as c9
from 
  (select  
                ref_0.student_id as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id as c3, 
                ref_0.student_id3 as c4, 
                ref_0.student_id as c5, 
                ref_0.student_id3 as c6, 
                (select student_id2 from students)
                   as c7, 
                ref_0.student_id3 as c8, 
                ref_0.student_id2 as c9
              from 
                students as ref_0
              where EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_0.student_id2 as c1
                  from 
                    students3 as ref_1
                  where (select student_id from students)
                       *
-- 150122846
 ref_0.student_id)) as subq_0
          right join students as ref_2
          on (subq_0.c6 = ref_2.student_id )
        inner join (select  
                ref_3.student_id2 as c0
              from 
                students as ref_3
              where ref_3.student_id3 is not NULL) as subq_1
          right join students as ref_4
          on (subq_1.c0 = ref_4.student_id )
        on (ref_2.student_id = subq_1.c0 )
      right join (select  
            ref_5.xxxxxxxx as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_5.ttt as c2, 
            ref_5.ttt as c3, 
            15 as c4
          from 
            students3 as ref_5
          where ref_5.student_id4 /
-- 1884661237
 ref_5.student_id4) as subq_2
      on ((((ref_2.student_id |
-- 2073785404
 subq_2.c2) 
              or (subq_0.c9 %
-- 137806862
 null)) 
            and (subq_2.c0 ^
-- 1452888574
 subq_0.c5)) 
          or (subq_2.c3 OR
-- 696947386
 subq_2.c3))
    inner join students3 as ref_6
    on (ref_4.student_id3 is NULL)
where (select ttt from students3)
     >
-- 1343606042
 case when ref_6.xxxxxxxx &
-- 1984210012
 ref_6.ttt then nullif(VALUES
-- 1028676782
(
        subq_2.c0),
      subq_2.c0) else nullif(VALUES
-- 1028676782
(
        subq_2.c0),
      subq_2.c0) end
    