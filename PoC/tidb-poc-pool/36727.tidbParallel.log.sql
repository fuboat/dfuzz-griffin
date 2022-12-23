select  
  ref_11.student_id2 as c0, 
  ref_12.student_id3 as c1, 
  ref_14.student_id3 as c2, 
  ref_2.student_id as c3, 
  ref_4.xxxxxxxx as c4, 
  subq_1.c4 as c5, 
  case when ref_14.student_id3 XOR
-- 1826620483
 ref_18.student_id then (select student_id4 from students3)
       else (select student_id4 from students3)
       end
     as c6, 
  37 as c7, 
  ref_1.student_id as c8, 
  ref_7.ttt as c9, 
  coalesce(ref_11.student_id,
    ref_6.student_id4) as c10, 
  ref_9.student_id4 as c11, 
  ref_8.xxxxxxxx as c12, 
  ref_13.ttt as c13, 
  ref_17.xxxxxxxx as c14, 
  ref_21.xxxxxxxx as c15, 
  ref_1.student_id3 as c16, 
  nullif(ref_21.ttt,
    (select ttt from students3)
      ) as c17, 
  ref_14.student_id2 as c18, 
  STR_TO_DATE
-- 732853814
(
    ref_18.student_id,
    ref_19.xxxxxxxx) as c19, 
  ref_21.xxxxxxxx as c20
from 
  students as ref_0
        inner join students as ref_1
          inner join students as ref_2
          on (EXISTS (
              select  
                  (select xxxxxxxx from students3)
                     as c0, 
                  ref_1.student_id as c1, 
                  ref_3.student_id as c2
                from 
                  students as ref_3
                where ref_3.student_id2 <=
-- 238962600
 (select xxxxxxxx from students3)
                    ))
        on (ref_0.student_id = ref_1.student_id )
      inner join students3 as ref_4
                inner join students as ref_5
                on (ref_4.student_id4 is NULL)
              left join students3 as ref_6
              on ((1<>1))
            left join students3 as ref_7
                left join students3 as ref_8
                on (ref_7.student_id4 /
-- 1605894428
 ref_8.student_id4)
              left join students3 as ref_9
              on (ref_9.xxxxxxxx LIKE
-- 1887658390
 ref_9.xxxxxxxx)
            on (ref_6.xxxxxxxx = ref_7.xxxxxxxx )
          inner join students3 as ref_10
          on (ref_9.ttt is not NULL)
        right join students as ref_11
          right join students as ref_12
                right join students3 as ref_13
                  inner join students as ref_14
                  on (ref_13.student_id4 = ref_14.student_id )
                on ((1=1))
              inner join students3 as ref_15
              on (ref_13.ttt ^
-- 2069110699
 ref_15.ttt)
            inner join students3 as ref_16
              inner join students3 as ref_17
              on (ref_16.ttt = ref_17.ttt )
            on (((1=1)) 
                or ((1=1)))
          on ((null ^
-- 773319847
 ref_17.xxxxxxxx) 
              or (ref_15.xxxxxxxx <=
-- 1776808933
 ref_15.xxxxxxxx))
        on (ref_9.xxxxxxxx is not NULL)
      on (ref_9.xxxxxxxx /
-- 352118606
 ref_8.student_id4)
    left join students as ref_18
          left join students3 as ref_19
            inner join students3 as ref_20
              inner join students3 as ref_21
              on ((ref_21.xxxxxxxx &&
-- 498777856
 ref_20.ttt) 
                  or (ref_20.ttt ||
-- 937558955
 ref_21.student_id4))
            on (ref_19.ttt = ref_20.ttt )
          on (ref_20.ttt /
-- 1760281936
 ref_20.ttt)
        inner join (select  
              ref_22.ttt as c0, 
              ref_22.student_id4 as c1, 
              ref_22.student_id4 as c2, 
              ref_22.ttt as c3, 
              ref_22.xxxxxxxx as c4, 
              ref_22.student_id4 as c5, 
              ref_22.xxxxxxxx as c6, 
              ref_22.ttt as c7, 
              ref_22.ttt as c8, 
              ref_22.ttt as c9, 
              ref_22.student_id4 as c10, 
              ref_22.xxxxxxxx as c11, 
              ref_22.xxxxxxxx as c12, 
              ref_22.xxxxxxxx as c13
            from 
              students3 as ref_22
            where EXISTS (
              select  
                  ref_22.xxxxxxxx as c0, 
                  ref_22.xxxxxxxx as c1, 
                  ref_23.student_id4 as c2, 
                  ref_22.student_id4 as c3, 
                  ref_22.xxxxxxxx as c4, 
                  ref_22.student_id4 as c5, 
                  ref_23.student_id4 as c6, 
                  ref_23.xxxxxxxx as c7, 
                  ref_23.student_id4 as c8, 
                  ref_23.xxxxxxxx as c9
                from 
                  students3 as ref_23
                where ref_22.xxxxxxxx MOD
-- 1630634994
 null)) as subq_0
        on (ref_18.student_id2 = subq_0.c1 )
      inner join (select  
            ref_24.ttt as c0, 
            ref_24.ttt as c1, 
            ref_24.xxxxxxxx as c2, 
            ref_24.student_id4 as c3, 
            ref_24.student_id4 as c4, 
            ref_24.xxxxxxxx as c5, 
            ref_24.student_id4 as c6
          from 
            students3 as ref_24
          where ((select ttt from students3)
                 XOR
-- 1282648518
 ref_24.xxxxxxxx) 
            and (EXISTS (
              select  
                  (select student_id from students)
                     as c0, 
                  ref_24.ttt as c1
                from 
                  students as ref_25
                where ref_25.student_id3 !=
-- 35005211
 ref_24.xxxxxxxx))) as subq_1
      on (ref_21.ttt is NULL)
    on ((1<>1))
where ref_8.ttt <
-- 1504569917
 VALUES
-- 336428585
(
    ref_10.ttt)