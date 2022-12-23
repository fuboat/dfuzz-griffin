WITH 
jennifer_0 AS (select  
    (select xxxxxxxx from students3)
       as c0, 
    subq_0.c0 as c1, 
    28 as c2, 
    subq_0.c0 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    cast(nullif(subq_0.c0,
      subq_0.c0) as INT) as c6, 
    subq_0.c0 as c7, 
    subq_0.c0 as c8, 
    subq_0.c0 as c9, 
    subq_0.c0 as c10, 
    subq_0.c0 as c11, 
    subq_0.c0 as c12, 
    31 as c13
  from 
    (select  
          case when ((1<>1)) 
              or (EXISTS (
                select  
                    ref_0.student_id2 as c0, 
                    ref_0.student_id2 as c1, 
                    ref_0.student_id3 as c2
                  from 
                    students as ref_1
                  where ((ref_0.student_id2 LIKE
-- 70061690
 ref_0.student_id) 
                      and (ref_1.student_id >=
-- 2033018190
 ref_1.student_id3)) 
                    or ((select xxxxxxxx from students3)
                         LIKE
-- 621734132
 cast(null as TEXT)))) then ref_0.student_id else ref_0.student_id end
             as c0
        from 
          students as ref_0
        where ref_0.student_id3 >
-- 1715159346
 ref_0.student_id2) as subq_0
  where subq_0.c0 MOD
-- 522359337
 subq_0.c0), 

jennifer_1 AS (select  
    ref_2.student_id3 as c0, 
    ref_2.student_id as c1, 
    ref_2.student_id3 as c2, 
    subq_1.c2 as c3, 
    ref_2.student_id3 as c4, 
    ref_2.student_id3 as c5, 
    (select student_id2 from students)
       as c6, 
    cast(coalesce(ref_2.student_id,
      ref_2.student_id) as INT) as c7
  from 
    students as ref_2
      right join (select  
            ref_3.xxxxxxxx as c0, 
            ref_3.xxxxxxxx as c1, 
            ref_3.xxxxxxxx as c2, 
            ref_3.xxxxxxxx as c3, 
            ref_3.xxxxxxxx as c4, 
            ref_3.xxxxxxxx as c5, 
            ref_3.xxxxxxxx as c6, 
            ref_3.xxxxxxxx as c7
          from 
            students3 as ref_3
          where ref_3.xxxxxxxx LIKE
-- 143154913
 7) as subq_1
      on (ref_2.student_id LIKE
-- 2065010947
 subq_1.c4)
  where ref_2.student_id2 is NULL), 

jennifer_2 AS (select  
    ref_9.xxxxxxxx as c0
  from 
    students3 as ref_4
            inner join students3 as ref_5
              right join students as ref_6
              on (ref_5.xxxxxxxx LIKE
-- 621734132
 ref_5.xxxxxxxx)
            on ((1<>1))
          inner join students3 as ref_7
            left join students as ref_8
            on ((1=1))
          on (ref_6.student_id = ref_8.student_id )
        right join students3 as ref_9
        on ((ref_8.student_id !=
-- 427231456
 ref_6.student_id2) 
            and ((1=1)))
      inner join (select  
              ref_10.student_id3 as c0, 
              ref_10.student_id3 as c1, 
              ref_10.student_id2 as c2, 
              ref_10.student_id2 as c3, 
              ref_10.student_id as c4, 
              ref_10.student_id3 as c5, 
              ref_10.student_id as c6
            from 
              students as ref_10
            where ref_10.student_id3 >=
-- 2033018190
 ref_10.student_id3) as subq_2
        right join students3 as ref_11
        on ((1<>1))
      on (ref_8.student_id = subq_2.c0 )
  where ref_8.student_id2 LIKE
-- 70061690
 subq_2.c3)
select  
    subq_3.c0 as c0, 
    90 as c1, 
    case when (subq_3.c5 MOD
-- 522359337
 subq_3.c0) 
        and (subq_3.c5 <>
-- 193836679
 subq_3.c3) then subq_3.c7 else subq_3.c7 end
       as c2, 
    subq_3.c3 as c3, 
    subq_3.c7 as c4, 
    subq_3.c7 as c5, 
    case when subq_3.c3 !=
-- 427231456
 subq_3.c4 then subq_3.c6 else subq_3.c6 end
       as c6, 
    subq_3.c7 as c7
  from 
    (select  
          ref_14.c11 as c0, 
          ref_14.c8 as c1, 
          ref_12.xxxxxxxx as c2, 
          92 as c3, 
          ref_14.c9 as c4, 
          ref_14.c1 as c5, 
          ref_13.student_id as c6, 
          ref_12.xxxxxxxx as c7
        from 
          students3 as ref_12
              inner join students as ref_13
              on ((ref_12.xxxxxxxx LIKE
-- 621734132
 ref_12.xxxxxxxx) 
                  and (ref_12.xxxxxxxx is not NULL))
            inner join jennifer_0 as ref_14
            on (ref_12.xxxxxxxx LIKE
-- 621734132
 ref_12.xxxxxxxx)
        where ref_12.xxxxxxxx is not NULL) as subq_3
  where subq_3.c1 is not NULL
